From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jupyterlab 1.0.4 fails to build, citing missing `tornado` version which exists
Date: Mon, 05 Aug 2019 15:24:41 +0000
Message-ID: <65625.c518280287@nixpkgs.nixlore.dev>
In-Reply-To: <65625@nixpkgs.nixlore.dev>
References: <65625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65625#issuecomment-518280287
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are couple minor issues with your current gist. There is a typo in definition of `my_jsonschema`: `propogatedBuildInputs` should read `propagatedBuildInputs` instead. There is also some problem with build inputs order. You need to understand that in most of the cases the dependencies of a python packages need to be present already at the time the package is being built. For instance `my_jupyterlab` will require `my_jupyterlab_server`, so it should include it in its `propagatedBuildInputs`. Including both packages in `python37.withPackages` is not effective because the build of `my_jupyterlab` derivation will fail before you can build derivation returned by the `python37.withPackages` function.

There were some other minor problems with your definition. I decided it would be simpler and more robust to turn your expressions into a nixpkgs overlay so that I can easily reuse existing definitions from nixpkgs:
```nix
self: super:

let
  pythonOverrides = python-self: python-super: {

    jupyterlab = python-super.jupyterlab.overrideAttrs (old: rec {
      name = "${pname}-${version}";
      pname = "jupyterlab";
      version = "1.0.4";

      src = python-super.fetchPypi {
        inherit pname version;
        sha256 = "0vhdbzrphirl3x37d4zh0gaxhs6f7wj0i30wy4878yjkmlr219rj";
      };

      patches = [];
    });

    jupyterlab_server = python-super.jupyterlab_server.overrideAttrs (old: rec {
      name = "${pname}-${version}";
      pname = "jupyterlab_server";
      version = "1.0.0";

      src = python-super.fetchPypi {
        inherit pname version;
        sha256 = "06hsyk0nrikcmqgv3l29bhgdmvdls1d9bfdwnl1pvxwkizp66zm7";
      };

      propagatedBuildInputs = old.propagatedBuildInputs ++ (with python-self; [ json5 ]);
    });

    json5 = python-super.buildPythonPackage rec {
      pname = "json5";
      version = "0.8.5";

      src = python-super.fetchPypi {
        inherit pname version;
        sha256 = "1c3k5blbhq7g2lnbap26a846ag5x19ivisd3wfzz6bzdl46hyjqj";
      };

      doCheck = false;
    };

    jsonschema = python-super.buildPythonPackage rec {
      pname = "jsonschema";
      version = "3.0.2";

      src = python-super.fetchPypi {
        inherit pname version;
        sha256 = "03anb4ljl624lixrsaxfi7i1iwavw39sd8cfkhcy0dr2dixjnjld";
      };

      propagatedBuildInputs = with python-self; [ attrs pyrsistent setuptools_scm ];
      doCheck = false;
    };

  };
in
  {
    python3 = super.python3.override { packageOverrides = pythonOverrides; };
    python3Packages = self.python3.pkgs;
    python37 = super.python37.override { packageOverrides = pythonOverrides; };
    python37Packages = self.python37.pkgs;
  }
```
This one seems to provide a working jupyterlab 1.0.4
