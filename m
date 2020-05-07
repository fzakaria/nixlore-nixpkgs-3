From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] google-drive-ocamlfuse: 0.7.2 -> 0.7.21
Date: Thu, 07 May 2020 20:24:03 +0000
Message-ID: <86469.rc421771587@nixpkgs.nixlore.dev>
In-Reply-To: <86469.patch.46b078da7001@nixpkgs.nixlore.dev>
References: <86469@nixpkgs.nixlore.dev> <86469.patch.46b078da7001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86469#discussion_r421771587
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocamlfuse/default.nix b/pkgs/development/ocaml-modules/ocamlfuse/default.nix
> @@ -1,22 +1,17 @@
> -{ stdenv, fetchFromGitHub, ocaml, camlidl, fuse, findlib }:
> +{ stdenv, buildDunePackage, fetchFromGitHub, camlidl, fuse }:
>  
> -stdenv.mkDerivation rec {
> +buildDunePackage {
>    pname = "ocamlfuse";
> -  version = "2.7.1_cvs5";
> +  version = "e35e76b";

Please find a better version number, possibly larger than `2.7.1_cvs6` and smaller than `2.7.2`
