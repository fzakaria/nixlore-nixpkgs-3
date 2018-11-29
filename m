From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to override glibc with a patch for a specific package?
Date: Thu, 29 Nov 2018 05:12:10 +0000
Message-ID: <50329.c442708823@nixpkgs.nixlore.dev>
In-Reply-To: <50329@nixpkgs.nixlore.dev>
References: <50329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50329#issuecomment-442708823
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's my error:

```
error: while evaluating anonymous function at nixpkgs/pkgs/top-level/impure.nix:15:1, called from undefined position:
while evaluating anonymous function at nixpkgs/pkgs/top-level/default.nix:20:1, called from nixpkgs/pkgs/top-level/impure.nix:82:1:
while evaluating anonymous function at nixpkgs/pkgs/stdenv/booter.nix:42:1, called from nixpkgs/pkgs/top-level/default.nix:97:10:
while evaluating 'dfold' at nixpkgs/pkgs/stdenv/booter.nix:60:27, called from nixpkgs/pkgs/stdenv/booter.nix:117:4:
while evaluating 'go' at nixpkgs/pkgs/stdenv/booter.nix:63:18, called from nixpkgs/pkgs/stdenv/booter.nix:72:13:
while evaluating 'folder' at nixpkgs/pkgs/stdenv/booter.nix:89:33, called from nixpkgs/pkgs/stdenv/booter.nix:68:18:
while evaluating 'allPackages' at nixpkgs/pkgs/top-level/default.nix:87:17, called from nixpkgs/pkgs/stdenv/booter.nix:101:10:
while evaluating anonymous function at nixpkgs/pkgs/top-level/stage.nix:12:1, called from nixpkgs/pkgs/top-level/default.nix:87:26:
while evaluating 'fix' at nixpkgs/lib/fixed-points.nix:19:9, called from nixpkgs/pkgs/top-level/stage.nix:136:3:
while evaluating 'extends' at nixpkgs/lib/fixed-points.nix:44:24, called from nixpkgs/lib/fixed-points.nix:19:20:
while evaluating 'stdenvOverrides' at nixpkgs/pkgs/top-level/stage.nix:105:27, called from nixpkgs/lib/fixed-points.nix:44:67:
while evaluating the attribute 'stdenv.overrides' at nixpkgs-overlays/default.nix:59:3:
while evaluating the attribute 'stdenv.isLinux' at nixpkgs/pkgs/top-level/stage.nix:85:5:
while evaluating the attribute 'stdenv' at nixpkgs/pkgs/top-level/stage.nix:77:12:
while evaluating the attribute 'stdenv' at nixpkgs/pkgs/stdenv/linux/default.nix:312:5:
while evaluating 'makeOverridable' at nixpkgs/lib/customisation.nix:72:24, called from nixpkgs/pkgs/stdenv/linux/default.nix:312:14:
while evaluating anonymous function at nixpkgs/pkgs/stdenv/generic/default.nix:3:1, called from nixpkgs/lib/customisation.nix:74:12:
while evaluating 'optionalAttrs' at nixpkgs/lib/attrsets.nix:321:25, called from nixpkgs/pkgs/stdenv/generic/default.nix:67:5:
while evaluating 'optional' at nixpkgs/lib/lists.nix:198:20, called from nixpkgs/pkgs/stdenv/linux/default.nix:356:16:
while evaluating 'go' at nixpkgs/pkgs/stdenv/booter.nix:63:18, called from nixpkgs/pkgs/stdenv/booter.nix:69:18:
while evaluating 'folder' at nixpkgs/pkgs/stdenv/booter.nix:89:33, called from nixpkgs/pkgs/stdenv/booter.nix:68:18:
while evaluating 'allPackages' at nixpkgs/pkgs/top-level/default.nix:87:17, called from nixpkgs/pkgs/stdenv/booter.nix:101:10:
while evaluating anonymous function at nixpkgs/pkgs/top-level/stage.nix:12:1, called from nixpkgs/pkgs/top-level/default.nix:87:26:
while evaluating 'fix' at nixpkgs/lib/fixed-points.nix:19:9, called from nixpkgs/pkgs/top-level/stage.nix:136:3:
while evaluating 'extends' at nixpkgs/lib/fixed-points.nix:44:24, called from nixpkgs/lib/fixed-points.nix:19:20:
while evaluating 'stdenvOverrides' at nixpkgs/pkgs/top-level/stage.nix:105:27, called from nixpkgs/lib/fixed-points.nix:44:67:
while evaluating the attribute 'stdenv.overrides' at nixpkgs-overlays/default.nix:59:3:
while evaluating the attribute 'stdenv.cc' at nixpkgs/pkgs/stdenv/generic/default.nix:138:14:
while evaluating 'go' at nixpkgs/pkgs/stdenv/booter.nix:63:18, called from nixpkgs/pkgs/stdenv/booter.nix:69:18:
while evaluating 'folder' at nixpkgs/pkgs/stdenv/booter.nix:89:33, called from nixpkgs/pkgs/stdenv/booter.nix:68:18:
while evaluating 'allPackages' at nixpkgs/pkgs/top-level/default.nix:87:17, called from nixpkgs/pkgs/stdenv/booter.nix:101:10:
while evaluating anonymous function at nixpkgs/pkgs/top-level/stage.nix:12:1, called from nixpkgs/pkgs/top-level/default.nix:87:26:
while evaluating 'fix' at nixpkgs/lib/fixed-points.nix:19:9, called from nixpkgs/pkgs/top-level/stage.nix:136:3:
while evaluating 'extends' at nixpkgs/lib/fixed-points.nix:44:24, called from nixpkgs/lib/fixed-points.nix:19:20:
while evaluating 'stdenvOverrides' at nixpkgs/pkgs/top-level/stage.nix:105:27, called from nixpkgs/lib/fixed-points.nix:44:67:
while evaluating the attribute 'stdenv.overrides' at nixpkgs-overlays/default.nix:59:3:
while evaluating the attribute 'stdenv.cc' at nixpkgs/pkgs/stdenv/generic/default.nix:138:14:
while evaluating 'go' at nixpkgs/pkgs/stdenv/booter.nix:63:18, called from nixpkgs/pkgs/stdenv/booter.nix:69:18:
while evaluating 'folder' at nixpkgs/pkgs/stdenv/booter.nix:89:33, called from nixpkgs/pkgs/stdenv/booter.nix:68:18:
while evaluating 'allPackages' at nixpkgs/pkgs/top-level/default.nix:87:17, called from nixpkgs/pkgs/stdenv/booter.nix:101:10:
while evaluating anonymous function at nixpkgs/pkgs/top-level/stage.nix:12:1, called from nixpkgs/pkgs/top-level/default.nix:87:26:
while evaluating 'fix' at nixpkgs/lib/fixed-points.nix:19:9, called from nixpkgs/pkgs/top-level/stage.nix:136:3:
while evaluating 'extends' at nixpkgs/lib/fixed-points.nix:44:24, called from nixpkgs/lib/fixed-points.nix:19:20:
while evaluating 'stdenvOverrides' at nixpkgs/pkgs/top-level/stage.nix:105:27, called from nixpkgs/lib/fixed-points.nix:44:67:
while evaluating the attribute 'stdenv.overrides' at nixpkgs-overlays/default.nix:59:3:
while evaluating the attribute 'stdenv.cc' at nixpkgs/pkgs/stdenv/generic/default.nix:138:14:
while evaluating 'makeOverridable' at nixpkgs/lib/customisation.nix:72:24, called from nixpkgs/pkgs/stdenv/linux/default.nix:90:19:
while evaluating anonymous function at nixpkgs/pkgs/build-support/cc-wrapper/default.nix:8:1, called from nixpkgs/lib/customisation.nix:74:12:
while evaluating the attribute 'binutils' at nixpkgs/pkgs/stdenv/linux/default.nix:196:7:
while evaluating the attribute 'binutils_nogold' at nixpkgs/pkgs/top-level/all-packages.nix:7526:3:
while evaluating 'lowPrio' at nixpkgs/lib/meta.nix:52:13, called from nixpkgs/pkgs/top-level/all-packages.nix:7526:21:
while evaluating 'addMetaAttrs' at nixpkgs/lib/meta.nix:15:28, called from nixpkgs/lib/meta.nix:52:18:
while evaluating 'wrapBintoolsWith' at nixpkgs/pkgs/top-level/all-packages.nix:6890:22, called from nixpkgs/pkgs/top-level/all-packages.nix:7512:18:
while evaluating 'callPackageWith' at nixpkgs/lib/customisation.nix:113:35, called from nixpkgs/pkgs/top-level/all-packages.nix:6890:42:
while evaluating 'makeOverridable' at nixpkgs/lib/customisation.nix:72:24, called from nixpkgs/lib/customisation.nix:117:8:
while evaluating anonymous function at nixpkgs/pkgs/build-support/bintools-wrapper/default.nix:8:1, called from nixpkgs/lib/customisation.nix:74:12:
while evaluating the attribute 'cc.nativeTools' at nixpkgs/pkgs/stdenv/generic/default.nix:138:14:
while evaluating 'override' at nixpkgs/lib/customisation.nix:78:20, called from nixpkgs-overlays/default.nix:60:10:
while evaluating 'makeOverridable' at nixpkgs/lib/customisation.nix:72:24, called from nixpkgs/lib/customisation.nix:78:29:
while evaluating anonymous function at nixpkgs/pkgs/build-support/cc-wrapper/default.nix:8:1, called from nixpkgs/lib/customisation.nix:74:12:
while evaluating the attribute 'libc' at nixpkgs-overlays/default.nix:56:3:
while evaluating the attribute 'glibc.override' at nixpkgs/pkgs/top-level/all-packages.nix:8995:3:
while evaluating 'callPackageWith' at nixpkgs/lib/customisation.nix:113:35, called from nixpkgs/pkgs/top-level/all-packages.nix:8989:16:
while evaluating 'makeOverridable' at nixpkgs/lib/customisation.nix:72:24, called from nixpkgs/lib/customisation.nix:117:8:
while evaluating anonymous function at nixpkgs/pkgs/development/libraries/glibc/default.nix:1:1, called from nixpkgs/lib/customisation.nix:74:12:
while evaluating the attribute 'cc.isGNU' at nixpkgs/pkgs/stdenv/generic/default.nix:138:14:
infinite recursion encountered, at undefined position
```
