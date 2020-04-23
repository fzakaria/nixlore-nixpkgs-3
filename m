From: "anmonteiro" <anmonteiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] reason-language-server: init at 1.7.8
Date: Thu, 23 Apr 2020 03:18:11 +0000
Message-ID: <85841.rc413478686@nixpkgs.nixlore.dev>
In-Reply-To: <85841.rc413475331@nixpkgs.nixlore.dev>
References: <85841@nixpkgs.nixlore.dev> <85841.rc413475331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85841#discussion_r413478686
X-GitHub-Login: anmonteiro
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

Agree it should.

You can do something like this: https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/ocaml/dune.nix#L7-L10

And it would avoid having to `override` `ocamlPackages` in the reason derivation.
