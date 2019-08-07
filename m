From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocaml-sat-solvers: init at 0.4
Date: Wed, 07 Aug 2019 16:01:38 +0000
Message-ID: <66275.rc311635903@nixpkgs.nixlore.dev>
In-Reply-To: <66275.patch.20435b9080e6@nixpkgs.nixlore.dev>
References: <66275@nixpkgs.nixlore.dev> <66275.patch.20435b9080e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66275#discussion_r311635903
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -519,6 +519,8 @@ let
>  
>      pgocaml = callPackage ../development/ocaml-modules/pgocaml {};
>  
> +    ocaml_sat_solvers = callPackage ../development/ocaml-modules/sat-solvers { };

This attribute and the directory containing the package should have the same name: `ocaml-sat-solvers` (the one you have used as value for “pname”, which is also the name used by findlib/ocamlfind…).
