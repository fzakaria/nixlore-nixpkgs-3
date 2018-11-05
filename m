From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDunePackage: add support function and use it in a few packages
Date: Mon, 05 Nov 2018 15:46:59 +0000
Message-ID: <49684.rc230799825@nixpkgs.nixlore.dev>
In-Reply-To: <49684.rc230719481@nixpkgs.nixlore.dev>
References: <49684@nixpkgs.nixlore.dev> <49684.rc230719481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49684#discussion_r230799825
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -17,6 +17,8 @@ let
>  
>      buildOcaml = callPackage ../build-support/ocaml { };
>  
> +    dunePackage = callPackage ../build-support/ocaml/dune.nix {};

Otherwise, what about `mkDuneDerivation`? It conveys the meaning better, I suppose, even, if it is less close to the convention (and conventions can change, it is never "too late"). After all, `mkDerivation` is itself based on the built-in `derivation`. If it was respecting the convention, it would be called `buildGeneric` or something like this.
