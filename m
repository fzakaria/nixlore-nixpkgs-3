From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Fix static building for ocaml-ng
Date: Wed, 27 Nov 2019 09:21:08 +0000
Message-ID: <73820.rc351171070@nixpkgs.nixlore.dev>
In-Reply-To: <73820.rc350538360@nixpkgs.nixlore.dev>
References: <73820@nixpkgs.nixlore.dev> <73820.rc350538360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73820#discussion_r351171070
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/js_of_ocaml/3.0.nix b/pkgs/development/tools/ocaml/js_of_ocaml/3.0.nix
> @@ -7,7 +7,8 @@ stdenv.mkDerivation {
>  
>  	inherit (js_of_ocaml-compiler) version src installPhase meta;
>  
> -	buildInputs = [ ocaml findlib dune ocaml-migrate-parsetree ppx_tools_versioned ];
> +	buildInputs = [ findlib ocaml-migrate-parsetree ppx_tools_versioned ];
> +  nativeBuildInputs = [ ocaml findlib dune ];

Fixed.
