From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Fix static building for ocaml-ng
Date: Thu, 05 Dec 2019 06:37:28 +0000
Message-ID: <73820.rc354130665@nixpkgs.nixlore.dev>
In-Reply-To: <73820.patch.78ec0e60c20b@nixpkgs.nixlore.dev>
References: <73820@nixpkgs.nixlore.dev> <73820.patch.78ec0e60c20b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73820#discussion_r354130665
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/nocrypto/default.nix b/pkgs/development/ocaml-modules/nocrypto/default.nix
> @@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
>    ];
>  
>    nativeBuildInputs = [ ocaml findlib ocamlbuild cc-wrapper ];
> -  buildInputs = [ ocamlbuild findlib topkg cpuid ocb-stubblr ];
> +  buildInputs = [ ocamlbuild findlib topkg cpuid ocb-stubblr ppx_deriving ];

`ppx_deriving` should be propagated.
