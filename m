From: "tvestelind" <tvestelind@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Synaptics touchpad enabled even though I explicitly configured it not to be
Date: Fri, 14 Oct 2016 22:40:51 +0000
Message-ID: <19560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19560
X-GitHub-Login: tvestelind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The Synaptics touchpad on my Thinkpad T450s is enabled even though I have explicitly disable it in configuration.nix using `services.xserver.enable = false`. I have even disabled it in BIOS but that didn't help either.
### Steps to reproduce

Install NixOS 16.09 on a Thinkpad T450s and set `services.xserver.enable = false`.
## Technical details
- I looked in the `server.conf` that X is started with but there is no `InputClass` for anything resembling a mouse
- `xinput --list` shows `SynPS/2 Synaptics TouchPad      id=11` and I can disable the touchpad manually using `xinput disable 11`
- There is some info about `config/udev` adding input device `SynPS/2 Synaptics TouchPad` in `/var/log/X.0.log`
- See further down for some attached files.
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
  16.09.741.354fd37 (Flounder)
- Nix version: (run `nix-env --version`)
  nix-env (Nix) 1.11.4
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  16.09.741.354fd37

[configuration.nix.txt](https://github.com/NixOS/nixpkgs/files/530559/configuration.nix.txt)
[nix-env-packages.txt](https://github.com/NixOS/nixpkgs/files/530563/nix-env-packages.txt)
[config.nix.txt](https://github.com/NixOS/nixpkgs/files/530564/config.nix.txt)
[X.0.log.txt](https://github.com/NixOS/nixpkgs/files/530562/X.0.log.txt)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19560
