From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Feature/mingw fixes
Date: Mon, 16 Jul 2018 18:53:50 +0000
Message-ID: <43559.rc202786547@nixpkgs.nixlore.dev>
In-Reply-To: <43559.patch.a7f208fc124f@nixpkgs.nixlore.dev>
References: <43559@nixpkgs.nixlore.dev> <43559.patch.a7f208fc124f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43559#discussion_r202786547
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -138,12 +138,12 @@ let
> [...]
> -    "--verbose" "--prefix=$out" "--libdir=\\$prefix/lib/\\$compiler" "--libsubdir=\\$pkgid"
> +    "--verbose" "--prefix=$out" "--libdir=\\$prefix/\\$compiler" "--libsubdir=\\$pkgid"
>      (optionalString enableSeparateDataOutput "--datadir=$data/share/${ghc.name}")
>      (optionalString enableSeparateDocOutput "--docdir=${docdir "$doc"}")
>      "--with-gcc=$CC" # Clang won't work without that extra information.
>      "--package-db=$packageConfDir"
> -    (optionalString (enableSharedExecutables && stdenv.isLinux) "--ghc-option=-optl=-Wl,-rpath=$out/lib/${ghc.name}/${pname}-${version}")
> +    (optionalString (enableSharedExecutables && stdenv.isLinux) "--ghc-option=-optl=-Wl,-rpath=$out/${ghc.name}/${pname}-${version}")

What is the purpose of this change?
