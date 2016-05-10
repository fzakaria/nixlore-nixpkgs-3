From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cron does not execute /etc/crontab
Date: Tue, 10 May 2016 21:40:34 +0000
Message-ID: <15373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15373
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Cron does not execute the system crontab.
### Steps to reproduce

Install and configure crontab:
/etc/nixos/configuration
`services.cron.enable = true;
 services.cron.systemCronJobs = [ "* * * * * wall CRON WORKS"];`

No message is received after 1 minute.
## Technical details
- System: 16.09pre82105.7465bcd (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre82105.7465bcd"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15373
