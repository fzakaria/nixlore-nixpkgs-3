From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [haskell] locally built ghc still suffers from "libz.so" problem while prebuilt ghc overcame it already?
Date: Mon, 18 Nov 2019 05:16:23 +0000
Message-ID: <73443.c554855221@nixpkgs.nixlore.dev>
In-Reply-To: <73443@nixpkgs.nixlore.dev>
References: <73443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73443#issuecomment-554855221
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@complyue I'm still having trouble understanding what you're trying to do, and what exactly is causing it to fail.  Could you try explaining it using simpler language?

From what I can tell from your comments, it looks like _either_ of the following is causing the build to fail when you try to build `websockets` with cabal:

1. overriding the GHC derivation to rename it to something like `ghc-8.6.5-ife`
2. naming the source tar-ball something like `ghc-8.6.5-ife-src.tar.xz`

Is this correct?

For 1., I don't know why this could be happening.  At what point are you seeing an error?  What is the exact error?

A quick `grep` through the nixpkgs codebase makes it seem like `ghc.name` is being used a couple places to determine directory structure:

```console
$ git grep 'ghc.name'
pkgs/development/haskell-modules/generic-builder.nix:    (optionalString enableSeparateDataOutput "--datadir=$data/share/${ghc.name}")
pkgs/development/haskell-modules/generic-builder.nix:    (optionalString (enableSharedExecutables && stdenv.isLinux) "--ghc-option=-optl=-Wl,-rpath=$out/lib/${ghc.name}/${pname}-${version}")
pkgs/development/haskell-modules/generic-builder.nix:      ${buildPkgDb ghc.name "$packageConfDir"}
pkgs/development/haskell-modules/generic-builder.nix:      local packageConfDir="$out/lib/${ghc.name}/package.conf.d"
pkgs/development/haskell-modules/with-packages-wrapper.nix:  name = ghc.name + "-with-packages";
pkgs/development/haskell-modules/with-packages-wrapper.nix:    local packageConfDir="$out/lib/${ghc.name}/package.conf.d";
```

I guess it is possible this could be causing an error?

Maybe you could try the build without renaming the compiler?

For 2., most of the time in nixpkgs, the `src`s aren't given names.  I'd suggest not adding a name here.  Atlhough I'd be surprised if this ended up causing an error.
