From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.hierarchy-builder: init at 0.9.0
Date: Thu, 02 Jul 2020 06:51:07 +0000
Message-ID: <82325.rc448784753@nixpkgs.nixlore.dev>
In-Reply-To: <82325.rc391042945@nixpkgs.nixlore.dev>
References: <82325@nixpkgs.nixlore.dev> <82325.rc391042945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82325#discussion_r448784753
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/hierarchy-builder/default.nix b/pkgs/development/coq-modules/hierarchy-builder/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "math-comp";
> +    repo = "hierarchy-builder";
> +    inherit (param) rev sha256;
> +  };
> +
> +  nativeBuildInputs = [ which ];
> +  buildInputs = [ coq coq.ocaml coq.ocamlPackages.elpi coq-elpi ];

I had in mind something like that, where the Coq package you use is not the same as the Coq package for building third-party libraries:

~~~
{ pkgs ? import <nixpkgs> {}
}:

with pkgs;

let
 # Coq for building libraries
 coqTiny = (coq_8_10.override { buildIde = false; csdp = null; })
  .overrideAttrs (o: { enableParallelBuilding = true; });
 coqPackages = mkCoqPackages coqTiny;
 # Coq for the end user
 coqFat = coq_8_10;
in

stdenv.mkDerivation {
name = "test";

buildInputs = [ coqFat coqPackages.ssreflect ];
}
~~~

The `.vo` files are identical.

However, this does not work for OCaml plug-ins: some CRC check fail at load time:

> Error: while loading
> /nix/store/an5bgv69msbi4vki9m5lck13rayakdgj-coq8.10-elpi-1.3.0/lib/coq/8.10/user-contrib/elpi/elpi_plugin.cmxs:
implementation mismatch on Vernacextend

I have no clue what causes the differences in these OCaml libraries…
