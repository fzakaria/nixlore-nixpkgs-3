From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibus-engines.table: fix after update of settings infrastructure
Date: Sat, 01 Jun 2019 20:37:56 +0000
Message-ID: <61978.rc289617716@nixpkgs.nixlore.dev>
In-Reply-To: <61978.patch.8f9327501905@nixpkgs.nixlore.dev>
References: <61978@nixpkgs.nixlore.dev> <61978.patch.8f9327501905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61978#discussion_r289617716
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-table/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-table/default.nix
> @@ -33,14 +33,24 @@ stdenv.mkDerivation rec {
> [...]
>      substituteInPlace $sourceRoot/engine/Makefile.am \
>        --replace "docbook2man" "docbook2man --sgml"
>    '';
>  
> -  postFixup = "wrapPythonPrograms";
> +  postFixup = ''
> +    wrapPythonPrograms
> +    sed -e 's/LookupTable/LookupTable.new/' \

```suggestion
```
