From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDunePackage: add support function and use it in a few packages
Date: Mon, 05 Nov 2018 11:36:51 +0000
Message-ID: <49684.rc230719481@nixpkgs.nixlore.dev>
In-Reply-To: <49684.patch.794158fcd54b@nixpkgs.nixlore.dev>
References: <49684@nixpkgs.nixlore.dev> <49684.patch.794158fcd54b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49684#discussion_r230719481
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -17,6 +17,8 @@ let
>  
>      buildOcaml = callPackage ../build-support/ocaml { };
>  
> +    dunePackage = callPackage ../build-support/ocaml/dune.nix {};

I would prefer `buildDunePackage` to be consistent with all other language abstraction such as `buildGoPackage`, `buildPythonLibrary` etc. Also since you are introducing a new abstraction there should be documentation with an example in `nixpkgs/doc/languages-frameworks`
