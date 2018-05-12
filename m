From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix some GHC dependencies on iOS
Date: Sat, 12 May 2018 08:13:15 +0000
Message-ID: <40393.rc187767721@nixpkgs.nixlore.dev>
In-Reply-To: <40393.r119620548@nixpkgs.nixlore.dev>
References: <40393@nixpkgs.nixlore.dev> <40393.r119620548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40393#discussion_r187767721
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -34,6 +34,10 @@ in
>  , enableStaticLibraries ? true
>  , enableHsc2hsViaAsm ? hostPlatform.isWindows && stdenv.lib.versionAtLeast ghc.version "8.4"
>  , extraLibraries ? [], librarySystemDepends ? [], executableSystemDepends ? []
> +# On macOS, statically linking against system frameworks is not supported;
> +# see https://developer.apple.com/library/content/qa/qa1118/_index.html
> +# They must be propagated to the environment of any executable linking with the library
> +, libraryDarwinFrameworkDepends ? [], executableDarwinFrameworkDepends ? []

Cabal refers to these dependencies simply as `frameworks` [in its `BuildInfo` type](http://hackage.haskell.org/package/Cabal-2.2.0.1/docs/Distribution-PackageDescription.html#t:BuildInfo), therefore I think we should adopt that nomenclature and simply call them `framework` here, too, rather than `darwinFramework`.
