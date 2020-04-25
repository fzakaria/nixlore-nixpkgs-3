From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] reason-language-server: init at 1.7.8
Date: Sat, 25 Apr 2020 19:33:58 +0000
Message-ID: <85841.rc415128525@nixpkgs.nixlore.dev>
In-Reply-To: <85841.rc413475331@nixpkgs.nixlore.dev>
References: <85841@nixpkgs.nixlore.dev> <85841.rc413475331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85841#discussion_r415128525
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1354,6 +1354,11 @@ in
>  
>    bs-platform = callPackage ../development/compilers/bs-platform {};
>  
> +  reason-language-server = callPackage ../development/tools/reason-language-server {
> +    ocamlPackages = ocaml-ng.ocamlPackages_4_08;
> +    inherit (ocaml-ng.ocamlPackages_4_08) buildDunePackage;
> +  };
> +

Whatever the answer to this question, the commit “reason: use the whole ocamlPackages set as a variable” is wrong.

In particular, its explanation (“This makes it much easier to override the version of ocaml reason is built against (`reason.override { ocamlPackages = ...; }` instead of having to override `ocaml`, `findlib`, `dune`, etc.”) is nonsense. If you want a `reason` built with a specific set of OCaml stuff, just use `ocaml-ng.ocamlPackages_XXX.reason`.
