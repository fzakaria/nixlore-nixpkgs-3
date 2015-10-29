From: "demin-dmitriy" <demin-dmitriy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] pinta: 1.4 -> 1.6
Date: Thu, 29 Oct 2015 07:18:32 +0000
Message-ID: <10688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10688
X-GitHub-Login: demin-dmitriy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are three distinct changes:
1. Updated pinta to version 1.6. Note, that package now uses `buildDotnetPackage` instead of plain `mkDerivation`. Also added manpages and .desktop file.
CC maintainer: @viric

In order to do 1., I needed:
2. Add dotnet package Mono.Addins (init at 1.2)
3. Add `makeWrapperArgs` argument to `buildDotnetPackage` (we have the same thing in `buildPythonPackage` and I think it should be often useful)
CC maintainer: @obadz

I stripped  `Version`, `Culture` and `PublicKeyToken` attributes from `<Reference Include="..." />`  in Pinta's .csproj files, so that `xbuild` could find those libraries. I don't know if that was a correct way to resolve that issue but something very similar happens in this monodevelop patch: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/dotnet-modules/patches/monodevelop-fsharpbinding.references.patch

I tested it locally just in case for both system="i686-linux" and system="x86_64-linux".

EDIT: removed unnecessary comment

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10688
base-commit: 6e44f0710a1b715f8855805251c123f39d8e549e
