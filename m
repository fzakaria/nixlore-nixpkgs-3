From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.topkg: refactoring
Date: Fri, 15 Dec 2017 13:13:18 +0000
Message-ID: <32680.rc157197332@nixpkgs.nixlore.dev>
In-Reply-To: <32680.rc157093637@nixpkgs.nixlore.dev>
References: <32680@nixpkgs.nixlore.dev> <32680.rc157093637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32680#discussion_r157197332
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/topkg/default.nix b/pkgs/development/ocaml-modules/topkg/default.nix
> @@ -4,6 +4,10 @@ if !stdenv.lib.versionAtLeast ocaml.version "4.01"
>  then throw "topkg is not available for OCaml ${ocaml.version}"
>  else
>  
> +let
> +  run = "ocaml -I ${findlib}/lib/ocaml/${ocaml.version}/site-lib/ pkg/pkg.ml";

Thanks!
