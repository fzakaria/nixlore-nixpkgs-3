From: "aragnon" <aragnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: collisions with (python?) buildEnv
Date: Wed, 25 Nov 2015 19:46:05 +0000
Message-ID: <11261.c159712508@nixpkgs.nixlore.dev>
In-Reply-To: <11261@nixpkgs.nixlore.dev>
References: <11261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11261#issuecomment-159712508
X-GitHub-Login: aragnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh This is it:
```
with import <nixpkgs> {};
let dependencies = rec {
  builder = builtins.toFile "builder.sh" ''
    source $stdenv/setup
    mkdir -p $out
    cat > $out/kernel.json << EOF
    $json
    EOF
  '';
  jupyter = python35Packages.notebook.override {
    postInstall = with python35Packages; ''
      mkdir -p $out/bin
      ln -s ${jupyter_core}/bin/jupyter $out/bin
      wrapProgram $out/bin/jupyter \
        --prefix PYTHONPATH : "${notebook}/lib/python3.5/site-packages:$PYTHONPATH" \
        --prefix PATH : "${notebook}/bin:$PATH"
    '';
  };

  python2 = pkgs.python27Full.buildEnv.override {
          extraLibs = with python27Packages; [
          ipykernel
          ipywidgets
          beautifulsoup4
# #     bokeh
# #     cloudpickle
          cython
       dill
       lightning
       matplotlib
       numba
       numpy
       pandas
       patsy
       pillow
       scikitimage
       scikitlearn
       scipy
       seaborn
#      statsmodels
      sympy
      ];
  };

    python27_kernel = stdenv.mkDerivation rec {
      name = "python27";
      buildInputs = [ python2 ];
      json = builtins.toJSON {
        argv = [ "${python27}/bin/python2.7"
               "-m" "ipykernel" "-f" "{connection_file}" ];
        display_name = "Python 2.7";
        language = "python";
        env = { PYTHONPATH = ""; };
        };
    inherit builder;
    };


  jupyter_config_dir = stdenv.mkDerivation {
    name = "jupyter";
    buildInputs = [
      python27_kernel
      ];


    builder = writeText "builder.sh" ''
      source $stdenv/setup
      mkdir -p $out/etc/jupyter/kernels $out/etc/jupyter/migrated
      ln -s ${python27_kernel} $out/etc/jupyter/kernels/${python27_kernel.name}
      cat > $out/etc/jupyter/jupyter_notebook_config.py << EOF
      import os
      c.KernelSpecManager.whitelist = {
       '${python27_kernel.name}'
      }
      c.NotebookApp.ip = os.environ.get('JUPYTER_NOTEBOOK_IP', 'localhost')
      EOF
    '';
  };
  tini = stdenv.mkDerivation rec {
    version = "0.8.3";
    name = "tini-${version}";
    src = fetchurl {
      url = "https://github.com/krallin/tini/archive/v0.8.3.tar.gz";
      sha256 ="1w7rj4crrcyv25idmh4asbp2sxzwyihy5mbpw384bzxjzaxn9xpa";
    };
    NIX_CFLAGS_COMPILE = [
      "-DPR_SET_CHILD_SUBREAPER=36"
      "-DPR_GET_CHILD_SUBREAPER=37"
    ];
    buildInputs = [ cmake ];
    postInstall = ''
      rm $out/bin/tini-static
    '';
  };
};
in with dependencies;
stdenv.mkDerivation rec {
  name = "jupyter";
  env = buildEnv { name = name; paths = buildInputs; };
  builder = builtins.toFile "builder.sh" ''
    source $stdenv/setup; ln -s $env $out
  '';
  buildInputs = [
    jupyter
    jupyter_config_dir
  ] ++ stdenv.lib.optionals stdenv.isLinux [ bash fontconfig tini ];
  shellHook = ''
    mkdir -p $PWD/.jupyter
    export JUPYTER_CONFIG_DIR=${jupyter_config_dir}/etc/jupyter
    export JUPYTER_PATH=${jupyter_config_dir}/etc/jupyter
    export JUPYTER_DATA_DIR=$PWD/.jupyter
    export JUPYTER_RUNTIME_DIR=$PWD/.jupyter
  '';
}
```
