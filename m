From: "xvapx" <xvapx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Clementine refuses to install because dependency libplist-1.12 is marked as insecure
Date: Fri, 10 Mar 2017 09:24:05 +0000
Message-ID: <23696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23696
X-GitHub-Login: xvapx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
[clementine](https://github.com/NixOS/nixpkgs/blob/3d104ab2b3e578cb4599b6fffbcc019b09547521/pkgs/applications/audio/clementine/default.nix) has an optional dependency on [libplist,](https://github.com/NixOS/nixpkgs/blob/8f60b43d9c46ac59722262d545025f23bfb8bb68/pkgs/development/libraries/libplist/default.nix), wich has been marked as insecure in [this](https://github.com/NixOS/nixpkgs/commit/30cea5f02245a20022ea93f8eec2f4fe053ad97a) commit.
It is possible to install it by adding "libplist-1.12" to nixpkgs.config.permittedInsecurePackages, but given that it is an optional dependency, it might be preferable to build clementine without it.


### Steps to reproduce

`nix-env -i clementine`

## Technical details

* System: NixOS: 17.09pre102667.2839b10 (Hummingbird)
* Nix version: 1.11.7
* Nixpkgs version: 17.09pre102667.2839b10

### Suggestion

I would like to submit a PR to add config.clementine switches to be able to easily deactivate any optional dependencies.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23696
