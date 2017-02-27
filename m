From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Changes needed by Reflex Platform
Date: Mon, 27 Feb 2017 14:55:06 +0000
Message-ID: <23199.rc103223459@nixpkgs.nixlore.dev>
In-Reply-To: <23199.rc103096342@nixpkgs.nixlore.dev>
References: <23199@nixpkgs.nixlore.dev> <23199.rc103096342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23199#discussion_r103223459
X-GitHub-Login: peti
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

@cstrahan, I am not aware of any particular reason why we shouldn't be able to switch to `symlinkJoin`. I assume that the `lndir` tool on which that function is based is no less portable that our implementation of `buildEnv` is ... so IMHO we should use whichever one is more convenient. Generally speaking, being able to rely on `bin` and `etc` referring to real directories in a ghcWithPackages environment sounds like a good idea.
