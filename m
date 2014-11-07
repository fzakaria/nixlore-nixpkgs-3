From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] release-lib: add option to use another package set
Date: Fri, 07 Nov 2014 11:30:47 +0000
Message-ID: <4869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4869
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows one to use release-lib for his own package trees, like this (release.nix for Hydra):
```
{ supportedSystems ? [ "x86_64-linux" ] }:
let
  lib = import <nixpkgs/pkgs/top-level/release-lib.nix> {
    inherit supportedSystems;
    packageSet = import <mytree>;
  };
in
lib.mapTestOn (lib.packagesWithMetaPlatform lib.pkgs)
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4869
base-commit: c8c7cc1f09fb306d9b0a6bb1aa68df64f0b889ef
