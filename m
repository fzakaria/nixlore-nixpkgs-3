From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.checkseum: init at 0.0.3
Date: Wed, 14 Nov 2018 19:06:26 +0000
Message-ID: <49733.rc233580019@nixpkgs.nixlore.dev>
In-Reply-To: <49733.patch.52043515372e@nixpkgs.nixlore.dev>
References: <49733@nixpkgs.nixlore.dev> <49733.patch.52043515372e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49733#discussion_r233580019
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/checkseum/default.nix b/pkgs/development/ocaml-modules/checkseum/default.nix
> @@ -12,12 +15,16 @@ stdenv.mkDerivation rec {
> [...]
> +  postPatch = stdenv.lib.optionalString (!hasC) ''
> +    rm -r bin src-c
> +  '';
> +
>    buildInputs = [ ocaml findlib dune alcotest cmdliner fmt rresult ];
>    propagatedBuildInputs = [ optint ];
>  
>    buildPhase = "dune build";

`buildDunePackage`?
