From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix `hoogleLocal` and `hoogle.nix` WIP
Date: Mon, 07 Aug 2017 19:27:33 +0000
Message-ID: <27991.rc131742811@nixpkgs.nixlore.dev>
In-Reply-To: <27991.patch.e9e25ec5fe77@nixpkgs.nixlore.dev>
References: <27991@nixpkgs.nixlore.dev> <27991.patch.e9e25ec5fe77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27991#discussion_r131742811
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -111,7 +115,7 @@ let
>    defaultConfigureFlags = [
>      "--verbose" "--prefix=$out" "--libdir=\\$prefix/lib/\\$compiler" "--libsubdir=\\$pkgid"
>      (optionalString enableSeparateDataOutput "--datadir=$data/share/${ghc.name}")
> -    (optionalString enableSeparateDocOutput "--docdir=$doc/share/doc")
> +    (optionalString enableSeparateDocOutput "--docdir=${docdir "$doc"}")
>      "--with-gcc=$CC" # Clang won't work without that extra information.

Please keep the old code here.
