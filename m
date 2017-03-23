From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stog: init at 0.17.0
Date: Thu, 23 Mar 2017 19:06:32 +0000
Message-ID: <24241.rc107757827@nixpkgs.nixlore.dev>
In-Reply-To: <24241.patch.71009d34c8d7@nixpkgs.nixlore.dev>
References: <24241@nixpkgs.nixlore.dev> <24241.patch.71009d34c8d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24241#discussion_r107757827
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/xtmpl/default.nix b/pkgs/development/ocaml-modules/xtmpl/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, fetchFromGitHub, ocaml, findlib, uutf, sedlex, ppx_tools, js_of_ocaml
> +, re }:
> +
> +if stdenv.lib.versionOlder ocaml.version "4.03"
> +then throw "xtmpl not supported for ocaml ${ocaml.version}"
> +else
> +stdenv.mkDerivation rec {
> +  name = "xtmpl${version}";

Please add a dash here too.
