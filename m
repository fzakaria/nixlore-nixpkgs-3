From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocplib-json-typed: init at 0.4
Date: Fri, 23 Sep 2016 19:01:30 +0000
Message-ID: <18779.rc80306587@nixpkgs.nixlore.dev>
In-Reply-To: <18779.patch.64b86a8b3579@nixpkgs.nixlore.dev>
References: <18779@nixpkgs.nixlore.dev> <18779.patch.64b86a8b3579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18779#discussion_r80306587
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocplib-json-typed/default.nix b/pkgs/development/ocaml-modules/ocplib-json-typed/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchgit, ocaml, findlib, ocplib-endian, uri }:
> +
> +let version = "0.4"; in
> +
> +stdenv.mkDerivation {
> +  name = "ocaml-ocplib-json-typed-${version}";
> +
> +  src = fetchgit {

You should use `fetchFromGitHub` instead of fetchgit (if the repo doesn't contain submodules)
