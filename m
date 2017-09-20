From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlfuse: 2.7-3 -> 2.7.1cvs5
Date: Wed, 20 Sep 2017 20:57:45 +0000
Message-ID: <29606.rc140090800@nixpkgs.nixlore.dev>
In-Reply-To: <29606.patch.64fa6dbfa8ca@nixpkgs.nixlore.dev>
References: <29606@nixpkgs.nixlore.dev> <29606.patch.64fa6dbfa8ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29606#discussion_r140090800
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocamlfuse/default.nix b/pkgs/development/ocaml-modules/ocamlfuse/default.nix
> @@ -1,12 +1,13 @@
>  { stdenv, fetchFromGitHub, ocaml, camlidl, fuse, findlib }:
>  
>  stdenv.mkDerivation rec {
> -  name = "ocamlfuse-2.7-3";
> +  name = "ocamlfuse-${version}";
> +  version = "2.7.1_cvs5";

This is not a valid version spec in nix. We would need something like `2.7.1cvs5` for nix and something else for the revision field. You could use to variables to build the version numbers for both.
