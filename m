From: "tokudan" <tokudan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: screen dies when ssh connection closes
Date: Sun, 29 May 2016 09:05:42 +0000
Message-ID: <15798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15798
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm used to running background programs in screen, however I just noticed that screen dies or is killed(?) when I log out and the ssh connection terminates.
### Steps to reproduce
1. Log into a system as a regular user through ssh
2. Open a new screen and enter something so you can recognize the session: screen
3. Hit CTRL+a, d to detach the session
4. Check if screen is still running: screen -ls
5. Disconnect or logout from the ssh connection. If you're using a ControlMaster connection, the background ssh process needs to be terminated.
6. Log into the system again
7. Check if screen is still running (it will be gone): screen -ls
## Technical details
- System: 16.09pre84211.d231cdf (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre84211.d231cdf"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15798
