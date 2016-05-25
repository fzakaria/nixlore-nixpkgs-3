From: "mz-pdm" <mz-pdm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: autoupgrade not run when the machine doesn't run all the time
Date: Wed, 25 May 2016 07:55:33 +0000
Message-ID: <15689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15689
X-GitHub-Login: mz-pdm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I've got the following options set in my configuration.nix:

  system.autoUpgrade.enable = true;
  system.autoUpgrade.dates = "11:45";

However, autoupgrade is never performed on my desktop computer that is switched on only during the day hours. systemd is not going to run the job the first day after boot:

# systemctl list-timers

NEXT                          LEFT          LAST                          PASSED    UNIT                         ACTIVATES
Thu 2016-05-26 02:15:00 CEST  16h left      n/a                           n/a       update-locatedb.timer        update-locatedb.service
Thu 2016-05-26 08:47:33 CEST  23h left      Wed 2016-05-25 08:47:33 CEST  55min ago systemd-tmpfiles-clean.timer systemd-tmpfiles-clean.service
Thu 2016-05-26 11:45:00 CEST  1 day 2h left n/a                           n/a       nixos-upgrade.timer          nixos-upgrade.service
### Steps to reproduce

Set the options in configuration.nix as above and check with systemctl when the job is going to be run.
## Technical details
- System: 16.03.836.aff03ae (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.03.836.aff03ae

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15689
