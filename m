From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-ng.ocamlPackages_4_06.camlimages: add meta-attrs
Date: Wed, 07 Mar 2018 14:34:20 +0000
Message-ID: <36418.rc172860073@nixpkgs.nixlore.dev>
In-Reply-To: <36418.patch.b2c8f8be810d@nixpkgs.nixlore.dev>
References: <36418@nixpkgs.nixlore.dev> <36418.patch.b2c8f8be810d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36418#discussion_r172860073
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/camlimages/default.nix b/pkgs/development/ocaml-modules/camlimages/default.nix
> @@ -9,4 +9,12 @@ stdenv.mkDerivation rec {
> [...]
>    inherit (jbuilder) installPhase;
> +  
> +  meta = with stdenv.lib; {
> +    branch = "5.0";
> +    homepage = https://bitbucket.org/camlspotter/camlimages;
> +    description = "OCaml image processing library";
> +    license = licenses.gpl2;
> +    maintainers = [ maintainers.vbgl maintainers maintainers.mt-caret ];

two maintainers seems fine.
