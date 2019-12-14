From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] dune: init at 2.1.0
Date: Sat, 14 Dec 2019 11:12:22 +0000
Message-ID: <74261.rc357911737@nixpkgs.nixlore.dev>
In-Reply-To: <74261.patch.000f19ff08cf@nixpkgs.nixlore.dev>
References: <74261@nixpkgs.nixlore.dev> <74261.patch.000f19ff08cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74261#discussion_r357911737
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/cppo/default.nix b/pkgs/development/tools/ocaml/cppo/default.nix
> @@ -7,11 +7,15 @@ assert stdenv.lib.versionAtLeast ocaml.version "3.12";
> [...]
>      buildInputs = [ dune ];
>      extra = {
> -      inherit (dune) installPhase;
> +      installPhase = ''
> +        runHook preInstall
> +        ${dune}/bin/dune install --prefix=$out --libdir=$OCAMLFIND_DESTDIR
> +        runHook postInstall
> +      '';

I don't understand these changes. What are they meant to fix? If running `dune install` is generally better than running `opaline`, why not change this in the Dune derivation itself?
