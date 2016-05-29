From: "dwenaus" <dwenaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: error when installing php
Date: Sun, 29 May 2016 23:24:32 +0000
Message-ID: <15818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15818
X-GitHub-Login: dwenaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

php does not install. no version in fact. 
### Steps to reproduce

$ nix-env -i php
## Technical details

result:
installing ‘php-7.0.5’
error: Package ‘uw-imap-2007f’ in ‘/nix/store/phqb57liyaqm9jxlawk47y3d97whq2bv-nixpkgs-16.09pre83147.df89584/nixpkgs/pkgs/tools/networking/uwimap/default.nix:39’ is not supported on ‘x86_64-darwin’, refusing to evaluate.
a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build` or any other Nix command you can add
  { allowBroken = true; }
to ~/.nixpkgs/config.nix.
- System: OS X 10.11.4
- Nix version: 1.11.2
- Nixpkgs version: "16.09pre83147.df89584"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15818
