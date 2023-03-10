From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.jupyter: init at f886e34
Date: Fri, 10 Mar 2023 14:07:33 +0000
Message-ID: <82203.rc1132426146@nixpkgs.nixlore.dev>
In-Reply-To: <82203.patch.bdd0db9f1724@nixpkgs.nixlore.dev>
References: <82203@nixpkgs.nixlore.dev> <82203.patch.bdd0db9f1724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82203#discussion_r1132426146
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/jupyter/default.nix b/pkgs/development/ocaml-modules/jupyter/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  meta = {
> +    homepage = https://github.com/akabe/ocaml-jupyter;
> +    description = "An OCaml kernel for Jupyter (IPython) notebook";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ kwshi ];
> +  };
> +}

```suggestion
{ lib
, fetchurl
, buildDunePackage
, cppo
, base
, uuidm
, base64
, lwt
, lwt_ppx
, logs
, stdint
, zmq
, zmq-lwt
, yojson
, ppx_yojson_conv
, ppx_deriving
, cryptokit
, opam
, ounit2
, ocp-indent
}:

buildDunePackage rec {
  pname = "jupyter";
  version = "2.8.2";

  minimumOCamlVersion = "4.10";
  duneVersion = "3";

  src = fetchurl {
    url = "https://github.com/akabe/ocaml-jupyter/archive/refs/tags/v${version}.tar.gz";
    sha256 = "sha256-npQcQyksrSknCHngqbORAqgwn2j3UFWFTVeixRiU+DQ=";
  };

  nativeBuildInputs = [
    cppo
  ];

  buildInputs = [
    base
    uuidm
    base64
    lwt
    lwt_ppx
    logs
    stdint
    zmq
    zmq-lwt
    yojson
    ppx_yojson_conv
    ppx_deriving
    cryptokit
  ];

  propagatedBuildInputs = [ opam ];

  checkInputs = [
    ounit2
    ocp-indent
  ];

  meta = {
    homepage = https://github.com/akabe/ocaml-jupyter;
    description = "An OCaml kernel for Jupyter (IPython) notebook";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ kwshi ];
    mainProgram = "ocaml-jupyter-opam-genspec";
  };
}
```
