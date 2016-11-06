From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-cstruct: 1.6.0 -> 2.3.0
Date: Sun, 06 Nov 2016 16:19:50 +0000
Message-ID: <20172.rc86689875@nixpkgs.nixlore.dev>
In-Reply-To: <20172.rc86688600@nixpkgs.nixlore.dev>
References: <20172@nixpkgs.nixlore.dev> <20172.rc86688600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20172#discussion_r86689875
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cstruct/default.nix b/pkgs/development/ocaml-modules/cstruct/default.nix
> @@ -1,20 +1,40 @@
> -{stdenv, writeText, fetchurl, ocaml, ocplib-endian, sexplib_p4, findlib,
> - async_p4 ? null, lwt ? null, camlp4}:
> +{stdenv, buildOcaml, fetchFromGitHub, writeText,
> + ocaml, ocplib-endian, sexplib_p4, findlib, ounit, camlp4,

Thank you! Implementing your suggestions seems to fix the build problem with enabled async support I encountered.
