From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] autoPatchelfHook: Fixes/improvements for Android SDK emulator
Date: Tue, 20 Nov 2018 22:30:39 +0000
Message-ID: <50802.c440452646@nixpkgs.nixlore.dev>
In-Reply-To: <50802@nixpkgs.nixlore.dev>
References: <50802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50802#issuecomment-440452646
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The autopatchelf implementation that I created uses colon separated library paths (as opposed to white space delimited Nix store paths) and can also inspect library sub folders in the same package. Is there also a way to add this kind of flexibility to the autopatchelf hook?

The library subdirectories for the same package are already inspected by autoPatchelfHook:

https://github.com/NixOS/nixpkgs/blob/503b41b9b2d726f10372e3daac713cc2042b8cf0/pkgs/build-support/setup-hooks/auto-patchelf.sh#L174-L177

However, when running `autoPatchelf` manually without the `postFixup` hook, it will only work on the path you've specified.

Maybe it makes sense to add shell function like `addAutoPatchelfSearchPath` (maybe with a shorter), which allows to add the patch to the dependency cache. 

Does that sound good for you?

And would such a function then also recurse into subdirectories or even have the same `--no-recurse` flag?

> My biggest struggle is to port the expression that patches the Android emulator. It needs external packages, as well as libraries that are bundled with the emulator package itself, as you may probably see while inspecting contents of this file: https://github.com/svanderburg/nix-androidenvtests/blob/nextgen/androidenv/emulator.nix

Seperately specifying `libs_i386` and `libs_x86_64` here shouldn't be necessary because `autoPatchelf` will only find compatible libraries or do you see a problem in that approach?
