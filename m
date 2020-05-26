From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Declare several versions of OCamlformat
Date: Tue, 26 May 2020 10:21:50 +0000
Message-ID: <88799.rc430308941@nixpkgs.nixlore.dev>
In-Reply-To: <88799.patch.bd1212313a2f@nixpkgs.nixlore.dev>
References: <88799@nixpkgs.nixlore.dev> <88799.patch.bd1212313a2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88799#discussion_r430308941
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9078,7 +9078,10 @@ in
>  
>    ocaml-crunch = ocamlPackages.crunch.bin;
>  
> -  ocamlformat = callPackage ../development/tools/ocaml/ocamlformat { };
> +  inherit (callPackage ../development/tools/ocaml/ocamlformat { })
> +    ocamlformat # lastest version
> +    ocamlformat_0_11_0 ocamlformat_0_12 ocamlformat_0_13_0 ocamlformat_0_14_0
> +    ocamlformat_0_14_1 ocamlformat_0_14_2;

Do we really need all these top-level attributes?

IMHO, using the `override` mechanism would be less ad-hoc.
