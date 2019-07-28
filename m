From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postgis: allow on Darwin
Date: Sun, 28 Jul 2019 07:49:06 +0000
Message-ID: <65460.rc307989930@nixpkgs.nixlore.dev>
In-Reply-To: <65460.rc307987272@nixpkgs.nixlore.dev>
References: <65460@nixpkgs.nixlore.dev> <65460.rc307987272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65460#discussion_r307989930
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/postgis.nix b/pkgs/servers/sql/postgresql/ext/postgis.nix
> @@ -43,14 +45,13 @@ stdenv.mkDerivation rec {
> [...]
>      mkdir -p $out/bin
> +    ln -s ${postgresql}/bin/postgres $out/bin/postgres
>    '';
>  
>    # create aliases for all commands adding version information
>    postInstall = ''
> +    rm $out/bin/postgres
>      for prog in $out/bin/*; do # */

That clearly seems to unbreak syntax highlighting in editors that get confused by `/*` on that same line.  One can see similar ones all over nixpkgs.
