From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibus-engines.table: fix after update of settings infrastructure
Date: Sun, 02 Jun 2019 08:54:41 +0000
Message-ID: <61978.rc289633070@nixpkgs.nixlore.dev>
In-Reply-To: <61978.rc289621565@nixpkgs.nixlore.dev>
References: <61978@nixpkgs.nixlore.dev> <61978.rc289621565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61978#discussion_r289633070
X-GitHub-Login: abbradar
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

IIRC `pygobject3` was removed because it should already have been propagated from `ibus` (I see it was added back after that so propagation apparently broke at some point). `wrapPythonPrograms` was indeed needed to add dependencies to the binary (long before they were propagated from ibus processes because we used `PYTHONPATH` but we moved to `sys.path`). `python3.withPackages` is a different way of handling this so this line is indeed not needed anymore.
