From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: patch wrong st-0.7 terminfo
Date: Thu, 09 Aug 2018 06:56:16 +0000
Message-ID: <44811.rc208823275@nixpkgs.nixlore.dev>
In-Reply-To: <44811.rc208814194@nixpkgs.nixlore.dev>
References: <44811@nixpkgs.nixlore.dev> <44811.rc208814194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44811#discussion_r208823275
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ncurses/default.nix b/pkgs/development/libraries/ncurses/default.nix
> @@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
>      sha256 = "05qdmbmrrn88ii9f66rkcmcyzp1kb1ymkx7g040lfkd1nkp7w1da";
>    };
>  
> -  patches = lib.optional (!stdenv.cc.isClang) ./clang.patch;
> +  patches = [ ./st-0.7.patch ] ++ lib.optional (!stdenv.cc.isClang) ./clang.patch;

Someone else already did this.
