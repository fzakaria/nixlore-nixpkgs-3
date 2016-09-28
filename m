From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ihaskell service ignores `haskellPackages` config option
Date: Wed, 28 Sep 2016 12:51:33 +0000
Message-ID: <19039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19039
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

ihaskell NixOS service exposes `haskellPackages` option but does nothing with it.
### Steps to reproduce

Set custom `haskellPackages` for `services.ihaskell.haskellPackages` in your NixOS config. Watch it be ignored.
## Technical details

We should be exposing and overriding the `ghcWithPackages` parameter of the ihaskell package just like the `xmonad` module does.
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
  N/A
- Nix version: (run `nix-env --version`)
  N/A
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  17.03.git.a36ecba

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19039
