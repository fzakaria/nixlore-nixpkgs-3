From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] reason-language-server: init at 1.7.8
Date: Thu, 23 Apr 2020 20:30:27 +0000
Message-ID: <85841.rc414102689@nixpkgs.nixlore.dev>
In-Reply-To: <85841.rc413475331@nixpkgs.nixlore.dev>
References: <85841@nixpkgs.nixlore.dev> <85841.rc413475331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85841#discussion_r414102689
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

Does the user of reason-language-server care about the version of OCaml that is used to build it? (i.e., does RLS behave differently depending on the version of OCaml used to build it?) Programs that use native OCaml serialization often do (for instance: unison, Coq, merlin).

If this is the case, it may make sense to put it inside `ocamlPackages`.

Otherwise just take `ocamlPackages` as argument (don’t take neither `reason` nor `buildDunePackage` as argument: read them from `ocamlPackages`).

In either case, `reason` should not take the whole `ocamlPackage` set as argument (because it is part of it).
