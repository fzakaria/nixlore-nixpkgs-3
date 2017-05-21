From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Janestreet 0.9
Date: Sun, 21 May 2017 16:30:19 +0000
Message-ID: <25658.rc117636812@nixpkgs.nixlore.dev>
In-Reply-To: <25658.patch.99a55979cc6e@nixpkgs.nixlore.dev>
References: <25658@nixpkgs.nixlore.dev> <25658.patch.99a55979cc6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25658#discussion_r117636812
X-GitHub-Login: Profpatsch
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

`args // {` decreases overridability, normally one wants to do `} // args` at the end.
