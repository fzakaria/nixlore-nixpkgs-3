From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgcrypt: Fix cross-compilation
Date: Mon, 26 Feb 2018 17:02:58 +0000
Message-ID: <35520.rc170663192@nixpkgs.nixlore.dev>
In-Reply-To: <35520.patch.1c1a6dfd239f@nixpkgs.nixlore.dev>
References: <35520@nixpkgs.nixlore.dev> <35520.patch.1c1a6dfd239f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35520#discussion_r170663192
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgcrypt/default.nix b/pkgs/development/libraries/libgcrypt/default.nix
> @@ -19,10 +21,19 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  depsBuildBuild = stdenv.lib.optional stdenv.isCross buildPackages.stdenv.cc;
> +
>    buildInputs = [ libgpgerror ]
>      ++ stdenv.lib.optional stdenv.isDarwin gettext
>      ++ stdenv.lib.optional enableCapabilities libcap;
>  
> +  preConfigure = if stdenv.isCross then ''

If `libgpgerror` doesn't depend on (native) `libgcrypt`, then hopefully this can be unconditional too?
