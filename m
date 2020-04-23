From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] reason-language-server: init at 1.7.8
Date: Thu, 23 Apr 2020 18:04:35 +0000
Message-ID: <85841.rc414011300@nixpkgs.nixlore.dev>
In-Reply-To: <85841.rc413475331@nixpkgs.nixlore.dev>
References: <85841@nixpkgs.nixlore.dev> <85841.rc413475331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85841#discussion_r414011300
X-GitHub-Login: NickHu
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

> Something else I remembered: given that Reason is a build time only dependency, does it even need to be on the same OCaml version than RLS? AFAIK there just needs to be a `refmt` binary in `$PATH` for Dune to compile a Reason project.

While I was packaging it seemed to break unless Reason used the same OCaml version.

> What about changing the expression so that instead of `buildDunePackage` and `ocamlPackages` it takes `ocaml-ng` and then picking these two things within the `pkgs/development/tools/reason-language-server/default.nix` ?

I don't have strong feelings either way, but I feel like someone who uses OCaml a lot more than me should make the decision.
