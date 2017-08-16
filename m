From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Updating, fixing and improving dmd
Date: Wed, 16 Aug 2017 10:33:36 +0000
Message-ID: <27743.rc133413862@nixpkgs.nixlore.dev>
In-Reply-To: <27743.rc132684889@nixpkgs.nixlore.dev>
References: <27743@nixpkgs.nixlore.dev> <27743.rc132684889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27743#discussion_r133413862
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dmd/2.067.1.nix b/pkgs/development/compilers/dmd/2.067.1.nix
> @@ -1,47 +1,135 @@
> [...]
>    # Buid and install are based on http://wiki.dlang.org/Building_DMD
>    buildPhase = ''
> -      cd src/dmd
> +      cd dmd
>        make -f posix.mak INSTALL_DIR=$out
> -      export DMD=$PWD/dmd
> +      ${
> +          let bits = if stdenv.is64bit then "64" else "32";

Done, thanks.
