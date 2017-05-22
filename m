From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Janestreet 0.9
Date: Mon, 22 May 2017 09:12:39 +0000
Message-ID: <25658.rc117697718@nixpkgs.nixlore.dev>
In-Reply-To: <25658.rc117636812@nixpkgs.nixlore.dev>
References: <25658@nixpkgs.nixlore.dev> <25658.rc117636812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25658#discussion_r117697718
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/janestreet/janePackage.nix b/pkgs/development/ocaml-modules/janestreet/janePackage.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchFromGitHub, ocaml, jbuilder, findlib }:
> +
> +{ name, version ? "0.9.0", buildInputs ? [], hash, ...}@args:
> +
> +if !stdenv.lib.versionAtLeast ocaml.version "4.03"
> +then throw "${name}-${version} is not available for OCaml ${ocaml.version}" else
> +
> +stdenv.mkDerivation (args // {

In general yes, but `janePackage` is not supposed to be a generic builder, it is fitted to a very homogeneous set of packages (and in practice it has worked well). Doing what you suggest would prevent changing the value of `buildInputs` as is done currently. If in the future, we want to make some more attributes configurable it can be done by using an argument with a default value (as for `version` or an `if`-test where this attribute is defined).
