From: "hannesm" <hannesm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-cstruct: 1.6.0 -> 2.3.0
Date: Sun, 06 Nov 2016 15:21:54 +0000
Message-ID: <20172.rc86688600@nixpkgs.nixlore.dev>
In-Reply-To: <20172.patch.488f17728d26@nixpkgs.nixlore.dev>
References: <20172@nixpkgs.nixlore.dev> <20172.patch.488f17728d26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20172#discussion_r86688600
X-GitHub-Login: hannesm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cstruct/default.nix b/pkgs/development/ocaml-modules/cstruct/default.nix
> @@ -1,20 +1,40 @@
> -{stdenv, writeText, fetchurl, ocaml, ocplib-endian, sexplib_p4, findlib,
> - async_p4 ? null, lwt ? null, camlp4}:
> +{stdenv, buildOcaml, fetchFromGitHub, writeText,
> + ocaml, ocplib-endian, sexplib_p4, findlib, ounit, camlp4,

to jump in here, cstruct 2.3.0 has dropped camlp4 support -- thus this is no longer a dependency.

from the opam file (https://github.com/ocaml/opam-repository/blob/master/packages/cstruct/cstruct.2.3.0/opam):

```
depends: [
  "ocamlfind" {build}
  "ounit"     {test}
  "ocplib-endian"
  "sexplib"
  "base-bytes"
]
depopts: [
  "ppx_tools"
  "async"
  "lwt"
]
```

not sure what your `sexplib_p4` is (I suspect a sexplib with camlp4 support), but cstruct does no longer need this, a sexplib without p4 support is fine!
