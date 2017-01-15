From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Coq: minor refactoring
Date: Sun, 15 Jan 2017 14:08:53 +0000
Message-ID: <21879.rc96138646@nixpkgs.nixlore.dev>
In-Reply-To: <21879.patch.798a87159b00@nixpkgs.nixlore.dev>
References: <21879@nixpkgs.nixlore.dev> <21879.patch.798a87159b00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21879#discussion_r96138646
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/coq/default.nix b/pkgs/applications/science/logic/coq/default.nix
> @@ -19,8 +20,8 @@ let
>     "8.6"	= "1pw1xvy1657l1k69wrb911iqqflzhhp8wwsjvihbgc72r3skqg3f";
>    }."${version}";
>    coq-version = builtins.substring 0 3 version;
> -  buildIde = lablgtk != null;
> -  ideFlags = if buildIde then "-lablgtkdir ${lablgtk}/lib/ocaml/*/site-lib/lablgtk2 -coqide opt" else "";
> +  camlp5 = ocamlPackages.camlp5_transitional;

It would have been simpler if `ocaml`, `findlib`, `lablgtk` are defined this way. Then the `inherit` can be made 1 line, and `buildInputs` doesn't require the `ocamlPackages` namespace prefix.
