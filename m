From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of builderDefsPackage
Date: Mon, 01 Feb 2016 21:11:58 +0000
Message-ID: <4210.c178193424@nixpkgs.nixlore.dev>
In-Reply-To: <4210@nixpkgs.nixlore.dev>
References: <4210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4210#issuecomment-178193424
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #12701 there are 9 packages left and a few Tex packages.

```
$ git grep builderDefsPackage
pkgs/applications/networking/instant-messengers/oneteam/default.nix:x@{builderDefsPackage
pkgs/applications/networking/instant-messengers/oneteam/default.nix:builderDefsPackage
pkgs/applications/networking/instant-messengers/oneteam/default.nix:  helperArgNames = ["stdenv" "fetchurl" "builderDefsPackage"] ++ 
pkgs/applications/networking/instant-messengers/vacuum/default.nix:x@{builderDefsPackage
pkgs/applications/networking/instant-messengers/vacuum/default.nix:builderDefsPackage
pkgs/applications/networking/instant-messengers/vacuum/default.nix:  helperArgNames = ["stdenv" "fetchurl" "builderDefsPackage"] ++ 
pkgs/applications/science/logic/leo2/default.nix:x@{builderDefsPackage
pkgs/applications/science/logic/leo2/default.nix:builderDefsPackage
pkgs/applications/science/logic/leo2/default.nix:  helperArgNames = ["stdenv" "fetchurl" "builderDefsPackage"] ++ 
pkgs/applications/science/logic/minisat/default.nix:x@{builderDefsPackage
pkgs/applications/science/logic/minisat/default.nix:builderDefsPackage
pkgs/applications/science/logic/minisat/default.nix:  helperArgNames = ["stdenv" "fetchurl" "builderDefsPackage"] ++
pkgs/applications/science/logic/satallax/default.nix:x@{builderDefsPackage
pkgs/applications/science/logic/satallax/default.nix:builderDefsPackage
pkgs/applications/science/logic/satallax/default.nix:  helperArgNames = ["stdenv" "fetchurl" "builderDefsPackage"] ++
pkgs/build-support/builder-defs/builder-defs.nix:       builderDefsPackage = bd: func:
pkgs/build-support/builder-defs/builder-defs.nix:           (builderDefsPackage bd (import (toString func)))
pkgs/build-support/builder-defs/template-auto-callable.nix:x@{builderDefsPackage
pkgs/build-support/builder-defs/template-auto-callable.nix:builderDefsPackage
pkgs/build-support/builder-defs/template-auto-callable.nix:  helperArgNames = ["stdenv" "fetchurl" "builderDefsPackage"] ++ 
pkgs/development/libraries/box2d/2.0.1.nix:x@{builderDefsPackage
pkgs/development/libraries/box2d/2.0.1.nix:builderDefsPackage
pkgs/development/libraries/box2d/2.0.1.nix:  helperArgNames = ["stdenv" "fetchurl" "builderDefsPackage"] ++ 
pkgs/misc/drivers/foo2zjs/default.nix:x@{builderDefsPackage
pkgs/misc/drivers/foo2zjs/default.nix:builderDefsPackage
pkgs/misc/drivers/foo2zjs/default.nix:  helperArgNames = ["stdenv" "fetchurl" "builderDefsPackage"] ++ 
pkgs/servers/http/4store/default.nix:x@{builderDefsPackage
pkgs/servers/http/4store/default.nix:builderDefsPackage
pkgs/servers/http/4store/default.nix:  helperArgNames = ["stdenv" "fetchurl" "builderDefsPackage"] ++ 
pkgs/servers/http/joseki/default.nix:x@{builderDefsPackage
pkgs/servers/http/joseki/default.nix:builderDefsPackage
pkgs/servers/http/joseki/default.nix:  helperArgNames = ["stdenv" "fetchurl" "builderDefsPackage"] ++
pkgs/top-level/all-packages.nix:  builderDefsPackage = builderDefs.builderDefsPackage builderDefs;
pkgs/top-level/all-packages.nix:  texLive = builderDefsPackage (callPackage ../tools/typesetting/tex/texlive) {
pkgs/top-level/all-packages.nix:    builderDefsPackage (callPackage ../tools/typesetting/tex/texlive/aggregate.nix) params;
pkgs/top-level/all-packages.nix:  texLiveContext = builderDefsPackage (callPackage ../tools/typesetting/tex/texlive/context.nix) {};
pkgs/top-level/all-packages.nix:  texLiveExtra = builderDefsPackage (callPackage ../tools/typesetting/tex/texlive/extra.nix) {};
pkgs/top-level/all-packages.nix:  texLiveCMSuper = builderDefsPackage (callPackage ../tools/typesetting/tex/texlive/cm-super.nix) {};
pkgs/top-level/all-packages.nix:  texLiveLatexXColor = builderDefsPackage (callPackage ../tools/typesetting/tex/texlive/xcolor.nix) {};
pkgs/top-level/all-packages.nix:  texLiveBeamer = builderDefsPackage (callPackage ../tools/typesetting/tex/texlive/beamer.nix) {};
pkgs/top-level/all-packages.nix:  texLiveModerncv = builderDefsPackage (callPackage ../tools/typesetting/tex/texlive/moderncv.nix) {};
pkgs/top-level/all-packages.nix:  texLiveModerntimeline = builderDefsPackage (callPackage ../tools/typesetting/tex/texlive/moderntimeline.nix) {};
```
