From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] OCaml build support: add oasis build system
Date: Wed, 07 Aug 2019 07:45:16 +0000
Message-ID: <65715.rc311410865@nixpkgs.nixlore.dev>
In-Reply-To: <65715.patch.b1f0e3ebc55e@nixpkgs.nixlore.dev>
References: <65715@nixpkgs.nixlore.dev> <65715.patch.b1f0e3ebc55e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65715#discussion_r311410865
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/tcslib/default.nix b/pkgs/development/ocaml-modules/tcslib/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, fetchFromGitHub, ocamlPackages, buildOasisPackage, ounit, ocaml_extlib, num }:
> +
> +buildOasisPackage rec {
> +  name = "tcslib";

Common practice is to call this attribute “pname”, as it lacks the version information.
