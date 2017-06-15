From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.utop: allow utop to locate topfile
Date: Thu, 15 Jun 2017 14:20:13 +0000
Message-ID: <26599.rc122214734@nixpkgs.nixlore.dev>
In-Reply-To: <26599.patch.8ac0e688091d@nixpkgs.nixlore.dev>
References: <26599@nixpkgs.nixlore.dev> <26599.patch.8ac0e688091d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26599#discussion_r122214734
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/utop/default.nix b/pkgs/development/tools/ocaml/utop/default.nix
> @@ -61,8 +61,8 @@ stdenv.mkDerivation rec {
>        --argv0 "" \
>        --prefix CAML_LD_LIBRARY_PATH ":" "${get "CAML_LD_LIBRARY_PATH"}" \
>        --prefix OCAMLPATH ":" "${get "OCAMLPATH"}" \
> -      --prefix OCAMLPATH ":" $(unset OCAMLPATH; addOCamlPath "$out"; printf %s "$OCAMLPATH")
> -
> +      --prefix OCAMLPATH ":" $(unset OCAMLPATH; addOCamlPath "$out"; printf %s "$OCAMLPATH") \
> +      --add-flags "-I ${findlib}/lib/ocaml/${stdenv.lib.getVersion ocaml}/site-lib"

Please stop me, If I am doing something stupid here. I just started to read real-world ocaml.
