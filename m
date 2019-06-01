From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibus-engines.table: fix after update of settings infrastructure
Date: Sat, 01 Jun 2019 23:46:26 +0000
Message-ID: <61978.rc289621692@nixpkgs.nixlore.dev>
In-Reply-To: <61978.rc289621565@nixpkgs.nixlore.dev>
References: <61978@nixpkgs.nixlore.dev> <61978.rc289621565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61978#discussion_r289621692
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-table/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-table/default.nix
> @@ -30,17 +30,32 @@ stdenv.mkDerivation rec {
> [...]
>    postUnpack = ''
>      substituteInPlace $sourceRoot/engine/Makefile.am \
>        --replace "docbook2man" "docbook2man --sgml"
>    '';
>  
> -  postFixup = "wrapPythonPrograms";
> +  postFixup = ''
> +    wrapPythonPrograms

All I can say is that @abbradar introduced this line to all ibus input methods in 66b05cd4e68408bf9026bb304f344b87c66feec3.
