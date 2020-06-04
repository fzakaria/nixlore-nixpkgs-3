From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-modules/lib: doJailbreak mangles `license-files` field
Date: Thu, 04 Jun 2020 11:57:19 +0000
Message-ID: <41857.c638802372@nixpkgs.nixlore.dev>
In-Reply-To: <41857@nixpkgs.nixlore.dev>
References: <41857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41857#issuecomment-638802372
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still an issue. Steps to reproduce:
```
env NIXPKGS_ALLOW_BROKEN=1 nix-instantiate -E 'let pkgs = (import <nixpkgs> {}).pkgs; in pkgs.haskell.lib.dontCheck (pkgs.haskell.lib.doJailbreak pkgs.haskellPackages.argon2)'
# Use the path of the drv in the next step.
nix-shell /nix/store/8zc329iy8i08wh947nv5wjz2pqq4dbxw-argon2-1.3.0.1.drv
cd $(mktemp -d)
genericBuild
# Feel free to interrupt the build anywhere after jailbreaking.
grep 'license-file:' argon2.cabal
```
