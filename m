From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Declare several versions of OCamlformat
Date: Tue, 26 May 2020 13:16:21 +0000
Message-ID: <88799.rc430403281@nixpkgs.nixlore.dev>
In-Reply-To: <88799.rc430308941@nixpkgs.nixlore.dev>
References: <88799@nixpkgs.nixlore.dev> <88799.rc430308941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88799#discussion_r430403281
X-GitHub-Login: Zimmi48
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

OK, thanks for clarifying. There's one last drawback in using the override method which is the reduced discoverability. Given that `ocamlformat` is always supposed to be pinned, the attributes do make sense to me. But I'm fine with any solution.
