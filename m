From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgcrypt: Fix cross-compilation
Date: Mon, 26 Feb 2018 17:09:18 +0000
Message-ID: <35520.rc170665448@nixpkgs.nixlore.dev>
In-Reply-To: <35520.rc170663003@nixpkgs.nixlore.dev>
References: <35520@nixpkgs.nixlore.dev> <35520.rc170663003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35520#discussion_r170665448
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgcrypt/default.nix b/pkgs/development/libraries/libgcrypt/default.nix
> @@ -19,10 +21,19 @@ stdenv.mkDerivation rec {
>    # The build enables -O2 by default for everything else.
>    hardeningDisable = stdenv.lib.optional stdenv.cc.isClang "fortify";
>  
> +  depsBuildBuild = stdenv.lib.optional stdenv.isCross buildPackages.stdenv.cc;

@Ericson2314 already done on staging :) https://github.com/NixOS/nixpkgs/commit/24ad5077f246f90315569b381b57fc701aa3ef77
