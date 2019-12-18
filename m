From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] dune: init at 2.1.0
Date: Wed, 18 Dec 2019 16:00:01 +0000
Message-ID: <74261.rc359427084@nixpkgs.nixlore.dev>
In-Reply-To: <74261.rc357911737@nixpkgs.nixlore.dev>
References: <74261@nixpkgs.nixlore.dev> <74261.rc357911737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74261#discussion_r359427084
X-GitHub-Login: marsam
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

~I simply prefer to use dune install over opaline. I recall trying to set it to into `buildDunePackage` but there were some failing packages, but I haven't investigated much.~  Edit: I've reverted these changes
I'll try to set into `buildDunePackage` it in another PR
