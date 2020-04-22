From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jupyter nbextensions stopped working in 19.09
Date: Wed, 22 Apr 2020 09:32:00 +0000
Message-ID: <74746.c617666124@nixpkgs.nixlore.dev>
In-Reply-To: <74746@nixpkgs.nixlore.dev>
References: <74746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74746#issuecomment-617666124
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still an issue in 20.03:

```nix
let
  nixpkgs-src = builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs-channels/tarball/dae3575cee5b88de966d06b11861c602975cb23a";
    sha256 = "0zv948jsw313fmwz3rbwna92hijq8ji3dqlzhliwkvxl1adh8pbg";
  };
  pkgs = import nixpkgs-src {};
  rise = pythonPackages: pythonPackages.buildPythonPackage rec {
      pname = "rise";
      version = "5.6.1";
      name = "${pname}-${version}";
      src = builtins.fetchurl {
        url = "https://files.pythonhosted.org/packages/source/r/${pname}/${name}.tar.gz";
        sha256 = "1mpl77mpjmldgsjk2x42blv2zj9zx662g6vd4b84vp0ss1lg0hqk";
      };
      propagatedBuildInputs = [ pythonPackages.notebook ];
    };
in pkgs.mkShell {
  buildInputs = [
    (pkgs.python3.withPackages (p: [ p.notebook (rise p) ]))
  ];
}
```
