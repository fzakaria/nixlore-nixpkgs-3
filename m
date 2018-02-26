From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Android Cross compilation
Date: Mon, 26 Feb 2018 17:55:34 +0000
Message-ID: <35451.rc170679465@nixpkgs.nixlore.dev>
In-Reply-To: <35451.patch.3a672cb7d219@nixpkgs.nixlore.dev>
References: <35451@nixpkgs.nixlore.dev> <35451.patch.3a672cb7d219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35451#discussion_r170679465
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libiconv/default.nix b/pkgs/development/libraries/libiconv/default.nix
> @@ -19,8 +20,8 @@ stdenv.mkDerivation rec {
>          sed '/^_GL_WARN_ON_USE (gets/d' -i srclib/stdio.in.h
>        '';
>  
> -  configureFlags =
> -    lib.optional stdenv.isFreeBSD "--with-pic";
> +  configureFlags = lib.optional stdenv.isFreeBSD "--with-pic"
> +    ++ lib.optionals androidMinimal [ "--enable-static" "--without-cxx" ];

I don't think `--without-cxx` is a valid configure flag for libiconv, please remove if  it isn't.
