From: "fkz" <fkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kde5 konsole terminal isn't working: displaying hundreds of tiny unreadable lines
Date: Sat, 27 Feb 2016 22:25:13 +0000
Message-ID: <13519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13519
X-GitHub-Login: fkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

To make sure that we are on the same page:
- Kernel: (run `uname -a`):
  Linux nixos 4.4.2 #1-NixOS SMP Wed Feb 17 20:31:25 UTC 2016 x86_64 GNU/Linux
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
  16.03.git.18b8adc (Emu)
- Nix version: (run `nix-env --version`)
  nix-env (Nix) 1.11.2
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  16.03.git.18b8adc (which is 40c586b7ce2c559374df435f46d673baf711c543 + cherry-picked d5a2c4cb05bd4274794fac2c268b2adb1901a749).
## Describe your issue here

konsole isn't working
### Expected result

A terminal is started with about maybe 30 lines
### Actual result

A terminal is started with about 600 lines, so none of them is actually readable. It also takes a few seconds until they're displayed. Other things like the menu are displayed normally.
### Steps to reproduce

`nix-shell -p kde5.konsole --run konsole`
### Workaround

Start konsole from an earlier profile. Or use kde4.konsole or any other terminal

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13519
