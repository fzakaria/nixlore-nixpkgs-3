From: "rehno-lindeque" <rehno-lindeque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Do Not Merge [yet]] Update jupyterlab
Date: Mon, 02 Sep 2019 04:08:40 +0000
Message-ID: <67423.c526994332@nixpkgs.nixlore.dev>
In-Reply-To: <67423@nixpkgs.nixlore.dev>
References: <67423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67423#issuecomment-526994332
X-GitHub-Login: rehno-lindeque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I seem to be having some initial success trying [this approach](https://discourse.nixos.org/t/allowing-multiple-versions-of-python-package-in-pythonpath-nixpkgs/3849) suggested by @costrouc.

Quick/rough experiment looked like this:

```nix
let
  packageOverrides = selfPythonPackages: pythonPackages: {
    # v1.3.0 not yet in nixpkgs
    nixpkgs-pytools =
      selfPythonPackages.callPackage (
        { lib
        , buildPythonPackage
        , fetchPypi
        , jinja2
        , setuptools
        , isPy27
        }:

        buildPythonPackage rec {
          pname = "nixpkgs-pytools";
          version = "1.3.0";
          disabled = isPy27;

          src = fetchPypi {
            inherit pname version;
            sha256 = "11skcbi1lf9qcv9j5ikifb4pakhbbygqpcmv3390j7gxsa85cn19";
          };

          propagatedBuildInputs = [
            jinja2
            setuptools
            selfPythonPackages.rope
          ];

          # tests require network ..
          doCheck = false;
        }) {};

    jsonschema_3_0_2 = pythonPackages.buildPythonPackage rec {
      pname = "jsonschema";
      version = "3.0.2";

      src = pythonPackages.fetchPypi {
        inherit pname version;
        sha256 = "03anb4ljl624lixrsaxfi7i1iwavw39sd8cfkhcy0dr2dixjnjld";
      };

      nativeBuildInputs = with selfPythonPackages; [ setuptools_scm nixpkgs-pytools ];
      checkInputs = with selfPythonPackages; [ nose mock vcversioner twisted perf ];
      propagatedBuildInputs = with selfPythonPackages; [ functools32 attrs pyrsistent ];

      # Rewrite imports, alter setup.cfg, replace pkgutil.get in _util.py
      postPatch = with selfPythonPackages; ''
        substituteInPlace jsonschema/tests/test_jsonschema_test_suite.py \
          --replace "python" "${pkgs.python3.pythonForBuild.interpreter}"

        substituteInPlace setup.cfg \
          --replace 'name = jsonschema' 'name = jsonschema_${src.outputHash}' \
          --replace 'jsonschema = schemas/*.json' 'jsonschema_${src.outputHash} = schemas/*.json'

        # Unsure if these are necessary
        # --replace 'jsonschema = jsonschema.cli:main' 'jsonschema_${src.outputHash} = jsonschema_${src.outputHash}.cli:main'
        # --replace 'jsonschema/__init__.py' 'jsonschema_${src.outputHash}/__init__.py'
        # --replace 'jsonschema/_reflect.py' 'jsonschema_${src.outputHash}/_reflect.py'

        substituteInPlace jsonschema/_utils.py \
          --replace 'pkgutil.get_data("jsonschema",' 'pkgutil.get_data("jsonschema_${jsonschema_3_0_2.src.outputHash}",'

        python-rewrite-imports \
          --path . \
          --replace jsonschema jsonschema_${jsonschema_3_0_2.src.outputHash}

      '';

      checkPhase = ''
        nosetests
      '';

      doCheck = false;
    };

    json5 = pythonPackages.buildPythonPackage rec {
      pname = "json5";
      version = "0.8.5";
      src = pythonPackages.fetchPypi {
        inherit pname version;
        sha256 = "1c3k5blbhq7g2lnbap26a846ag5x19ivisd3wfzz6bzdl46hyjqj";
      };
      doCheck = false;
    };

    jupyterlab_server = pythonPackages.buildPythonPackage rec {
      pname = "jupyterlab_server";
      version = "1.0.6";
      src = pythonPackages.fetchPypi {
        inherit pname version;
        sha256 = "1bax8iqwcc5p02h5ysdc48zvx7ll5jfzfsybhb3lfvyfpwkpb5yh";
      };
      nativeBuildInputs = with selfPythonPackages; [ nixpkgs-pytools ];
      propagatedBuildInputs = with selfPythonPackages; [
        notebook
        json5
        jsonschema_3_0_2
      ];
      doCheck = false;

      # Substitute the requirement for jsonschema in setup.py  and rewrite all imports.
      postPatch = with selfPythonPackages; ''
        substituteInPlace setup.py --replace "jsonschema>=3.0.1" "jsonschema_${jsonschema_3_0_2.src.outputHash}>=${jsonschema_3_0_2.version}"
        python-rewrite-imports \
          --path . \
          --replace jsonschema jsonschema_${jsonschema_3_0_2.src.outputHash}
      '';

    };
```
