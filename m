From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell's lib/links causes conflicts on Darwin
Date: Fri, 25 May 2018 02:51:36 +0000
Message-ID: <41069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41069
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I told my coworker they might want to use `haskellPackages.pointfree` and `haskellPackages.ghcid`.
```
installing 'pointfree-1.1.1.3'
installing 'ghcid-0.6.10'
building '/nix/store/6w4ka8hvpa2bizmgkcj90zsa6g5c19kg-user-environment.drv'...
error: packages '/nix/store/vhd71bm9z197sbhkykqjqg157kzgyzzg-pointfree-1.1.1.3/lib/links/libHStext-1.2.3.0-GmbS1eycnDHLhZQQeWF5x-ghc8.2.2.dylib' 
and '/nix/store/bx3r5mkdpd41ych837vn2aba01gichg5-ghcid-0.6.10/lib/links/libHStext-1.2.3.0-GmbS1eycnDHLhZQQeWF5x-ghc8.2.2.dylib' 
have the same priority 5; use 'nix-env --set-flag priority NUMBER INSTALLED_PKGNAME'
to change the priority of one of the conflicting packages (0 being the highest priority)
```
### Steps to reproduce
```
$ nix-env -f '<nixpkgs>' -iA haskellPackages.pointfree haskellPackages.ghcid
```
## Technical details

Mac OS X 10.13.3

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41069
