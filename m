From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Changes needed by Reflex Platform
Date: Mon, 27 Feb 2017 06:09:19 +0000
Message-ID: <23199.rc103141116@nixpkgs.nixlore.dev>
In-Reply-To: <23199.rc103096342@nixpkgs.nixlore.dev>
References: <23199@nixpkgs.nixlore.dev> <23199.rc103096342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23199#discussion_r103141116
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/with-packages-wrapper.nix b/pkgs/development/haskell-modules/with-packages-wrapper.nix
> @@ -46,14 +47,18 @@ let
>    llvm          = lib.makeBinPath
>                    ([ llvmPackages.llvm ]
>                     ++ lib.optional stdenv.isDarwin llvmPackages.clang);
> +  ghcLibdirLink = runCommand "ghc_libdir" {} ''
> +    mkdir -p '${libDir}'
> +    echo '${ghcLibdir}' > '${libDir}/ghc_libdir_override'

Actually, I think I know why this is used. Last time I checked, `buildEnv` would try to create as few directories as possible, instead attempting to symlink as many existing directories as possible. If two entries in `paths` have the same directory, it would then be forced to create a new directory and symlink the *contents* of each of those two entries into that new directory.

Because there's an option (in this patch) to allow setting a default setting for `ghc_libdir` in the `ghcjs/base.nix` expression, we need to toss in something like `ghcLibdirLink` in `paths` to force `baseEnv`'s hand, so the user can supply an overriding setting in `ghcWithPackages`. Gross, but it works.

`pkgs.symlinkJoin` behaves much better here, as it always creates directories in the derivation it produces, rather than trying to use symlinks everywhere.

@peti is there any downside you can see in switching from `buildEnv` to `symlinkJoin` here?
