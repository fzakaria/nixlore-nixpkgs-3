From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] A selection of cross-compiling fixes
Date: Tue, 24 Apr 2018 19:42:45 +0000
Message-ID: <39420.rc183856179@nixpkgs.nixlore.dev>
In-Reply-To: <39420.rc183850392@nixpkgs.nixlore.dev>
References: <39420@nixpkgs.nixlore.dev> <39420.rc183850392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39420#discussion_r183856179
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/rng-tools/default.nix b/pkgs/tools/security/rng-tools/default.nix
> @@ -9,6 +9,12 @@ stdenv.mkDerivation rec {
>      sha256 = "13h7lc8wl9khhvkr0i3bl5j9bapf8anhqis1lcnwxg1vc2v058b0";
>    };
>  
> +  # For cross-compilation
> +  configureFlags = [ "AR=${stdenv.cc.bintools.targetPrefix}ar" ];
> +  postPatch = ''
> +    substituteInPlace Makefile.in --replace "AR = ar" ""

Also, since AR in the environment is already target-prefixed, are the configureFlags needed?
