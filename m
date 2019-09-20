From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.ocaml-protoc: init at 1.2.0
Date: Fri, 20 Sep 2019 06:22:37 +0000
Message-ID: <68962.rc326485469@nixpkgs.nixlore.dev>
In-Reply-To: <68962.rc325250418@nixpkgs.nixlore.dev>
References: <68962@nixpkgs.nixlore.dev> <68962.rc325250418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68962#discussion_r326485469
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/protoc/default.nix b/pkgs/development/ocaml-modules/protoc/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, fetchFromGitHub, buildOcaml, ppx_deriving_protobuf }:
> +
> +buildOcaml rec {

Don’t use `buildOcaml`, unless you want to package a legacy library from Jane Street at version 113.33 for OCaml 4.02.
