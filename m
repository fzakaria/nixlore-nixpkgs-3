From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add jackline and (updated) ocaml-dependencies
Date: Thu, 03 Nov 2016 11:29:48 +0000
Message-ID: <20090.rc86324077@nixpkgs.nixlore.dev>
In-Reply-To: <20090.patch.361975cd93dd@nixpkgs.nixlore.dev>
References: <20090@nixpkgs.nixlore.dev> <20090.patch.361975cd93dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20090#discussion_r86324077
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cstruct/default.nix b/pkgs/development/ocaml-modules/cstruct/default.nix
> @@ -1,20 +1,29 @@
> -{stdenv, writeText, fetchurl, ocaml, ocplib-endian, sexplib_p4, findlib,
> - async_p4 ? null, lwt ? null, camlp4}:
> +{stdenv, buildOcaml, fetchFromGitHub, writeText, ocaml, ocplib-endian, sexplib_p4, findlib,
> + async_p4 ? null, lwt ? null, camlp4, ppx_tools ? null}:

It’ a lot nicer to explicitly create switches for those, then sane defaults can be enforced directly in the package function:

``` nix
{ asyncSupport ? false, async_p4 ? null
, … }:

with stdenv.lib;
assert asyncSupport -> async_p4 != null;
…
  configureFlags = optional asyncSupport async_p4 ++ …
```
