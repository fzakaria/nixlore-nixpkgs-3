From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Minor cross nixos fixes
Date: Fri, 10 Aug 2018 03:50:13 +0000
Message-ID: <44621.rc209138542@nixpkgs.nixlore.dev>
In-Reply-To: <44621.rc209024906@nixpkgs.nixlore.dev>
References: <44621@nixpkgs.nixlore.dev> <44621.rc209024906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44621#discussion_r209138542
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
> @@ -69,9 +69,11 @@ stdenv.mkDerivation rec {
>    buildInputs = [ libelf setupHook pcre ]
>      ++ optionals stdenv.isLinux [ utillinuxMinimal ]; # for libmount
>  
> -  nativeBuildInputs = [ pkgconfig perl python gettext ];
> +  nativeBuildInputs = [ pkgconfig perl python ];
>  
> -  propagatedBuildInputs = [ zlib libffi gettext libiconv ];
> +  propagatedNativeBuildInputs = [ gettext ];

Hmm, yeah, if `gettext` comes with a tool that is used at build-time (I presume it's to parse all the source code of the project to find all the original translations of the strings), then that binary needs to be moved to the `dev` output. (The cross `stdenv` stille needs to be fixed to include such tools in `PATH`, though).
