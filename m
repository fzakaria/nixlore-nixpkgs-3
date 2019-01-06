From: "pukkamustard" <pukkamustard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages: Use lib.makeScope
Date: Sun, 06 Jan 2019 09:23:18 +0000
Message-ID: <53357.c451727433@nixpkgs.nixlore.dev>
In-Reply-To: <53357@nixpkgs.nixlore.dev>
References: <53357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53357#issuecomment-451727433
X-GitHub-Login: pukkamustard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you please explain how to override the OCaml compiler in the new setting (e.g., what to achieve what is described there: https://discourse.nixos.org/t/install-ocaml-flambda-compiler/1618/2). Thanks.
```
oP = ocamlPackages.overrideScope' (self: super: {
    ocaml = super.ocaml.override { flambdaSupport = true; };
});
```
Things in `ocamlPackages` will be rebuilt with the overridden `ocaml` (if required).

A more complete example that uses [nixpkgs overlays](https://nixos.org/nixpkgs/manual/#chap-overlays), overrides `lwt4` and adds a custom OCaml package to `ocamlPackages`:
```
let
overlay = self: super: {
  ocamlPackages = super.ocamlPackages.overrideScope' (self: super: {

    ocaml = super.ocaml.override { flambdaSupport = true; };

    lwt4 = callPackage ./my_custom_lwt {};

    my_ocaml_package = callPackage ./my_ocaml_package {};

  });
};

in

with <nixpkgs> {
  overlays = [ overlay ];
};

ocamlPackages.buildDunePackage rec {
  pname = "an-ocaml-project";
  version = "1.0";

  minimumOCamlVersion = "4.03";

  src = ./.;

  buildInputs = with ocamlPackages; [ utop ];
  propagatedBuildInputs = with ocamlPackages;
    [ cohttp-lwt my_ocaml_package ];

}
```
This will give a build environment with overridden OCaml compiler, a custom lwt version and a custom package. Any packages that require lwt (`cohttp-lwt`) will use the custom version.
