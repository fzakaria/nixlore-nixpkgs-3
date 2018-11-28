From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.buildDunePackage: fix meta.platforms
Date: Wed, 28 Nov 2018 08:49:46 +0000
Message-ID: <51115.rc236987110@nixpkgs.nixlore.dev>
In-Reply-To: <51115.rc236846365@nixpkgs.nixlore.dev>
References: <51115@nixpkgs.nixlore.dev> <51115.rc236846365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51115#discussion_r236987110
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/ocaml/dune.nix b/pkgs/build-support/ocaml/dune.nix
> @@ -25,12 +25,12 @@ stdenv.mkDerivation ({
> [...]
> -
>  } // args // {
>  
>    name = "ocaml${ocaml.version}-${pname}-${version}";
>  
>    buildInputs = [ ocaml dune findlib ] ++ buildInputs;
>  
> +  meta = args.meta // { platforms = args.meta.platforms or ocaml.meta.platforms; };

Well spotted, thanks.
