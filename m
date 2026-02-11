From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: fixed-point args for derivation builders
Date: Wed, 11 Feb 2026 18:16:16 +0000
Message-ID: <489490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489490
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260211181616.wRK2C73lPvp_SgLZ4IYuyzFYFMRenRXU-Eyc-CI-EKU@z>

## Describe the problem 

Since #234651 was merged, many derivation builders have been rebuilt using this excellent helper. This is great because it mostly unifies the API for builders, rather than the mostly ad-hoc mess before. This issue is for tracking the builders that are left.

This is for things that are shaped like so:
```nix
let
myBuilder = { arg1, arg2 }:
  stdenv.mkDerivation { inherit arg1 arg2; };
in
#...
```

Would also be nice to add documentation when these builders are modified as well :). Either inline so that the documentation shows up on Noogle, or docs in the docs directory for the Nixpkgs reference. 

It is also generally recommended to move builders to their own separate file rather than having them inline, then just `myBuilder = callPackage ./my-builder.nix { }`.

## Tracking

This list is incomplete.

- [x] buildEnv #432957
- [x] symlinkJoin #489233
- [x] applyPatches #489874
- [x] requireFile #487780
- [ ] writeShellApplication #460420
- [x] writeTextFile #458888 #513709
- [x] buildFHSenv #498806
- [x] buildFHSEnvBubblewrap #498806
- [x] appimageTools.wrapAppImage #498806
- [x] appimageTools.wrapType2 #498806
- [ ] hunspell dict builders #453947 
- [ ] linux kernel builder #471118 
- [ ] [buildLinux](https://github.com/NixOS/nixpkgs/blob/3afdb93b9dec358bb6bb56f955205bceb8e5f7c1/pkgs/os-specific/linux/kernel/generic.nix)
- [ ] beamPackages.buildErlangMk
- [ ] beamPackages.buildMix
- [ ] beamPackages.buildRebar3
- [ ] beamPackages.buildHex
- [ ] [erlang interpreter builder](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/erlang/generic-builder.nix)
- [x] mkKops #489533
- [ ] dotnetCorePackages.mkNugetDeps
- [ ] dotnetCorePackages.mkNugetSource
- [ ] dotnetCorePackages.buildDotnetGlobalTool
- [ ] dotnetCorePackages.buildDotnetModule
- [ ] python3Packages.mkPythonMetaPackage
- [ ] python3Packages.mkPythonEditablePackage
- [ ] ~~mkLLVMPackages~~
- [ ] agdaPackages.withPackages'
- [ ] agdaPackages.mkDerivation
- [x] ~~mkYarnPackage~~ #324246
- [x] ~~mkYarnModules~~ #324246
- [ ] mkRuby
- [ ] dockerTools.mkRootLayer
- [ ] dockerTools.mkPureLayer
- [ ] dockerTools.buildImage
- [ ] dockerTools.buildLayeredImage
- [ ] dockerTools.buildImageWithNixDb
- [ ] dockerTools.buildLayeredImageWithNixDb
- [ ] dockerTools.mergeDrvs
- [ ] dockerTools.buildNixShellImage
- [ ] mkSaneConfig #562658
- [ ] mkTerraform
- [ ] replaceVarsWith
- [ ] replaceVars
- [ ] buildUBoot
- [ ] ociTools.buildContainer
- [ ] haskell.lib.buildStackProject
- [ ] buildArmTrustedFirmware
- [ ] vmTools.buildRPM
- [ ] srcOnly
- [ ] buildBazelPackage
- [ ] dhallPackages.buildDhallDirectoryPackage
- [ ] buildVscode
- [ ] dhallPackages.buildDhallGitHubPackage
- [ ] dhallPackages.buildDhallUrl
- [ ] releaseTools.debBuild
- [ ] releaseTools.mvnBuild
- [ ] releaseTools.rpmBuild
- [ ] rustPlatform.importCargoLock
- [ ] buildRustCrate
- [ ] buildNimPackage #561257
- [ ] buildMozillaMach
- [ ] buildFHSEnvChroot
- [ ] buildTeleport
- [ ] testers.testVersion
- [ ] testers.testBuildFailure'
- [ ] testers.lycheeLinkCheck
- [ ] testers.testEqualContents
- [ ] buildDartApplication
- [ ] buildEmscriptenPackage
- [ ] buildOptee
- [ ] buildHomeAssistantComponent
- [ ] buildRubyGem
- [ ] chromium.mkDerivation
- [ ] [source electron builder](https://github.com/NixOS/nixpkgs/blob/2f0fe97440a8015a027295eebbd208c39606e78b/pkgs/development/tools/electron/common.nix)
- [ ] [binary electron builder](https://github.com/NixOS/nixpkgs/blob/2f0fe97440a8015a027295eebbd208c39606e78b/pkgs/development/tools/electron/binary/generic.nix)
- [ ] concatTextFile
- [ ] writeShellApplication
- [x] flutter.buildFlutterApplication #494789
- [ ] makePkgconfigItem
- [ ] [syncthing builder](https://github.com/NixOS/nixpkgs/blob/80bdc1e5ce51f56b19791b52b2901187931f5353/pkgs/applications/networking/syncthing/default.nix#L14-L20)
- [ ] fetchtorrent
- [ ] mitmCache.fetch
- [ ] makeAutostartItem #544951
- [ ] [tree-sitter grammar builder](https://github.com/NixOS/nixpkgs/blob/c9e6cd244e50f67d2644de7b254fb9208af8724e/pkgs/by-name/tr/tree-sitter/grammars/build-grammar.nix)
- [x] buildFishPlugin #536604
- [x] tmuxPlugins.mkTmuxPlugin #554924 
- [ ] buildTopkgPackage
- [x] runCommand #551663
- [ ] zig.fetchDeps #605659

---
GitHub: https://github.com/NixOS/nixpkgs/issues/489490
