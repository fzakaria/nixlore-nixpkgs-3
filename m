From: "mgttlinger" <mgttlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] OCaml build support: add oasis build system
Date: Wed, 07 Aug 2019 04:54:26 +0000
Message-ID: <65715.rc311368091@nixpkgs.nixlore.dev>
In-Reply-To: <65715.rc311152964@nixpkgs.nixlore.dev>
References: <65715@nixpkgs.nixlore.dev> <65715.rc311152964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65715#discussion_r311368091
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/ocaml/oasis.nix b/pkgs/build-support/ocaml/oasis.nix
> @@ -1,10 +1,24 @@
> [...]
> -  buildInputs = [ ocaml_oasis ] ++ buildInputs;
> + assert minimumOcamlVersion != null ->
> +          stdenv.lib.versionOlder minimumOcamlVersion ocaml.version;
> +
> +stdenv.mkDerivation (args // {
> +  name = "ocaml-${name}-${version}";
> +
> +  buildInputs = [ ocaml findlib ocamlbuild camlp4 ocaml_oasis ] ++ buildInputs;

ocamlbuild is needed
