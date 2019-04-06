From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyre: 0.0.20 -> 0.0.22
Date: Sat, 06 Apr 2019 13:10:17 +0000
Message-ID: <58618.rc272795309@nixpkgs.nixlore.dev>
In-Reply-To: <58618@nixpkgs.nixlore.dev>
References: <58618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58618#discussion_r272795309
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/base64/v3_1_0.nix b/pkgs/development/ocaml-modules/base64/v3_1_0.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchzip, ocaml, dune }:
> +
> +let version = "3.1.0"; in
> +
> +stdenv.mkDerivation {

Please use `buildDunePackage`
