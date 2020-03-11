From: "kwshi" <kwshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.jupyter: init at f886e34
Date: Wed, 11 Mar 2020 20:53:43 +0000
Message-ID: <82203.c597873399@nixpkgs.nixlore.dev>
In-Reply-To: <82203@nixpkgs.nixlore.dev>
References: <82203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82203#issuecomment-597873399
X-GitHub-Login: kwshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl AFAIK `ocaml-jupyter-opam-genspec` is meant for those who use [OPAM](http://opam.ocaml.org/) to manage their OCaml install/packages.  Its only role is, as a convenience, to auto-generate the [Jupyter kernelspec files](https://jupyter-client.readthedocs.io/en/stable/kernels.html#kernel-specs) using OPAM variables to point to the correct paths where the kernel binary is installed.

For those who use Nix to manage their OCaml packages, that program is not relevant since (1) it tries to ask OPAM for its install path, and OPAM may very well not be installed; (2) whatever paths it generates are irrelevant, since the actual binary would be installed in the Nix store, not the OPAM store; (3) NixOS users won't use the kernelspec files produced by the genspec program anyway but rather configure it through the NixOS module system.

Following the example given in the NixOS module docs, here is a sample configuration (in configuration.nix) that would be used to setup an OCaml kernel:
```
{
  ocaml = {
    displayName = "OCaml";
    argv = [
      "${ocamlPackages.jupyter}/bin/ocaml-jupyter-kernel"
      "--connection_file"
      "{connection_file}"
    ];
    language = "ocaml";
  };
}
```
(I should note that I haven't tested whether this exactly works, or how to get additional packages loaded into the kernel--being somewhat new to NixOS, I still haven't quite figured out how to test my NixOS config using custom packages not in the main channel, etc.  Any suggestions/help would be appreciated!)

Finally, regarding version numbers: previous versions of the OCaml Jupyter package were not build-able on NixOS without OPAM, so I had opened an issue and the author had recently fixed it to make it friendly to non-OPAM users.  There has not been another actual "release" since then, so instead of a proper version I picked the latest commit ID to make it work.  When the author of that package does make a release version, then I will update the version here to match.
