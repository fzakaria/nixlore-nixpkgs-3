From: "elasticdog" <elasticdog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonPackages.gdal broken on x86_64-darwin
Date: Thu, 01 Sep 2016 15:56:13 +0000
Message-ID: <18194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18194
X-GitHub-Login: elasticdog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

This package is reporting that it is not supported on darwin systems. I discovered this issue when trying to update `pythonPackages.ansible2`, which had worked cleanly previously (I last updated probably a month ago). I looked through the nixpkgs Git log to see if any recent _gdal_ changes were pushed related to OS X specifically, but I did not see anything too obvious. Perhaps this commit 674aa05abca627d?
### Steps to reproduce

```
$ nix-env -iA nixpkgs.gdal
error: Package ‘gdal-2.1.1’ in ‘/nix/store/3ix4qwxv1l4czrsb4ipy2wv08pxrs7mh-nixpkgs-16.09pre90351.e446b9f/nixpkgs/pkgs/development/libraries/gdal/default.nix:59’ is not supported on ‘x86_64-darwin’, refusing to evaluate.
a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build` or any other Nix command you can add
  { allowBroken = true; }
to ~/.nixpkgs/config.nix.
```
## Technical details
- System: OS X El Capitan (10.11.6)
- Nix version: nix-env (Nix) 1.11.3
- Nixpkgs version: "16.09pre-git" (nixpkgs-unstable channel updated on 2016-09-01)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18194
