#!/bin/bash
# 오라클 서버(ubuntu 계정)에서 실행: 알림 스크립트와 매주 예약(systemd 타이머)을 설치한다.
# 사용: 저장소의 generate_and_notify.py 와 server/ 폴더를 ~/lotto720/ 에 복사한 뒤
#       bash ~/lotto720/server/install.sh
set -euo pipefail
cd "$HOME/lotto720"

# 텔레그램 설정 파일 (이미 있으면 건드리지 않음)
if [ ! -f .env ]; then
  printf 'TELEGRAM_TOKEN=\nTELEGRAM_CHAT_ID=\n' > .env
  echo ".env 생성: 텔레그램 토큰과 채팅 ID를 직접 입력하세요 (nano ~/lotto720/.env)"
fi
chmod 600 .env

sudo install -m 644 server/lotto720-notify.service server/lotto720-notify.timer /etc/systemd/system/
sudo systemctl daemon-reload
sudo systemctl enable --now lotto720-notify.timer
systemctl list-timers lotto720-notify.timer --no-pager
