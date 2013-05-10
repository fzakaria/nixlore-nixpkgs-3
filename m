From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.textIcu does not build on OS X
Date: Fri, 10 May 2013 19:42:59 +0000
Message-ID: <508.c17740511@nixpkgs.nixlore.dev>
In-Reply-To: <508@nixpkgs.nixlore.dev>
References: <508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508#issuecomment-17740511
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem seems to be that `icu` is built as a "framework". (The icu shared libraries have a `dylib` suffix instead of an `so` suffix.) This means that the system searches for those libraries in `$DYLD_FRAMEWORK_PATH` (but not in `$LD_LIBRARY_PATH`). I'm not sure how do deal with this issue. The build for the Haskell package `text-icu` tries to link the icu libraries, but fails, because there is no search path configured. The `--extra-lib-dirs` flags that are passed to Cabal don't seem to have an effect either. Now, we could simply set `$DYLD_FRAMEWORK_PATH` in the build environment, but that setting works only during the _build_. There's no guarantee that binaries linked with `text-icu` will find the required icu libraries later when they're run.

It would be great if some Mac guru could take a look at this issue. I don't have access to a Darwin box, so I cannot work on this phenomenon.
