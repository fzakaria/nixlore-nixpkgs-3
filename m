From: "nhooyr" <nhooyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: getting types.optionSet is deprecated message constantly.
Date: Tue, 18 Oct 2016 01:00:38 +0000
Message-ID: <19636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19636
X-GitHub-Login: nhooyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm on latest master. I keep getting this message:

`trace: types.optionSet is deprecated; use types.submodule instead`

As far as I can tell, the only usage of optionSet is in https://github.com/NixOS/nixpkgs/blob/a6e4e8f600e67af8dc7c03c14058d1c0a02ddc1a/nixos/modules/system/boot/systemd-nspawn.nix#L102

I'm not even sure if that is causing it because no line number is printed.

(as a side note, can someone review https://github.com/nhooyr/nixpkgs/blob/ea7256f6043e1686f4e4a1c2beac177a10a85d67/nixos/modules/services/networking/tlsmuxd.nix to make sure my module definition is following best practices. it's a package for https://github.com/nhooyr/tlsmuxd)
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...) 17.03.git.b0edd34 (Gorilla)
- Nix version: (run `nix-env --version`) nix-env (Nix) 1.11.4
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`) "17.03.git.b0edd34"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19636
