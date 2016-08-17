From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux kernel 4.7.0-grsec build script broken
Date: Wed, 17 Aug 2016 16:03:54 +0000
Message-ID: <17801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17801
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`DEPMOD  4.7.0-grsec
make[1]: Leaving directory '/tmp/nix-build-linux-4.7.drv-0/build'
unlink: cannot unlink '/nix/store/0r55r9vsv5y40w29pzdwh3nwj0n5s6n7-linux-4.7/lib/modules/4.7.0/build': No such file or directory`

This is because the folder isn't `.../modules/4.7.0/build`, but `.../modules/4.7.0-grsec`. 
## Technical details
- System: 16.09pre-git (Flounder), hardened-stdenv branch
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09pre88185.52a875f

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17801
