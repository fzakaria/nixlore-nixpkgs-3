From: "comonoid" <comonoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild always downloads nix expressions when doing --upgrade
Date: Fri, 27 May 2016 14:31:58 +0000
Message-ID: <15755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15755
X-GitHub-Login: comonoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When --upgrade'ing, nixos-rebuild always downloads nix expressions even if they are the same version (not a real upgrade).
### Steps to reproduce

nixos-rebuild [something] --upgrade
## Technical details

It happened about a week ago or more.
As i can see, it's certainly not an important bug and i just waited...
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
  # nixos-version
  16.03.858.b8d7324 (Emu)
- Nix version: (run `nix-env --version`)
  # nix-env --version
  nix-env (Nix) 1.11.2
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  # nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
  "16.03.858.b8d7324"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15755
