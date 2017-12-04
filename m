From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flow: 0.59.0 -> 0.60.1
Date: Mon, 04 Dec 2017 17:50:18 +0000
Message-ID: <32312.rc154723151@nixpkgs.nixlore.dev>
In-Reply-To: <32312.patch.c785c44f14db@nixpkgs.nixlore.dev>
References: <32312@nixpkgs.nixlore.dev> <32312.patch.c785c44f14db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32312#discussion_r154723151
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/flow/default.nix b/pkgs/development/tools/analysis/flow/default.nix
> @@ -1,24 +1,24 @@
> -{ stdenv, fetchFromGitHub, lib, ocaml, libelf, cf-private, CoreServices, findlib, camlp4, sedlex, ocamlbuild }:

Does it need specifically lwt 2? It seems to work well with more recent versions of lwt; probably you should use the generic `ocaml_lwt` attribute.
