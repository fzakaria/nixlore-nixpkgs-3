From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibus-engines.table: fix after update of settings infrastructure
Date: Sun, 02 Jun 2019 00:00:41 +0000
Message-ID: <61978.rc289621939@nixpkgs.nixlore.dev>
In-Reply-To: <61978.rc289621565@nixpkgs.nixlore.dev>
References: <61978@nixpkgs.nixlore.dev> <61978.rc289621565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61978#discussion_r289621939
X-GitHub-Login: jtojnar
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

Yeah, and the commit also removed `pygobject3` from deps. `wrapPythonPrograms` is used to put python modules from deps to a wrapper but we already achieve the same with `python3.withPackages` and do not have python modules in deps.
