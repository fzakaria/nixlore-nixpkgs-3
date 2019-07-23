From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] framac: 18 -> 19 and update why3
Date: Tue, 23 Jul 2019 20:09:44 +0000
Message-ID: <63494.rc306509948@nixpkgs.nixlore.dev>
In-Reply-To: <63494.patch.d82a0f228616@nixpkgs.nixlore.dev>
References: <63494@nixpkgs.nixlore.dev> <63494.patch.d82a0f228616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63494#discussion_r306509948
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/why3/default.nix b/pkgs/applications/science/logic/why3/default.nix
> @@ -9,14 +10,33 @@ stdenv.mkDerivation rec {
> [...]
> -      ocaml findlib num lablgtk ocamlgraph zarith menhir ]) ++
> -    stdenv.lib.optionals (ocamlPackages.ocaml == coq.ocamlPackages.ocaml ) [
> -      coq ocamlPackages.camlp5
> -    ];
> +  buildInputs = with ocamlPackages; [
> +    ocaml findlib num ocamlgraph zarith menhir
> +    # Compressed Sessions
> +    camlzip

num and camlzip should be propagated
