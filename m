From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python36: Problem using Pillow
Date: Sat, 08 Sep 2018 00:31:59 +0000
Message-ID: <46314.c419598587@nixpkgs.nixlore.dev>
In-Reply-To: <46314@nixpkgs.nixlore.dev>
References: <46314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46314#issuecomment-419598587
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the right incantation for a `nix-shell` expression to 1) let me have `virtualenv` on the PATH and 2) load Pillow and other nix python libs correctly:
```nix
with import <nixpkgs> {};
with pkgs.python36Packages;
stdenv.mkDerivation {
  name = "impurePythonEnv";

  buildInputs = [
    glibcLocales # for character support (unicode etc)
    glfw
    zlib

    (python36.buildEnv.override {  
      #
      # these packages are required for virtualenv and pip to work:
      #
      extraLibs = [    
        python36Full
        python36Packages.cffi
        python36Packages.virtualenv
        python36Packages.pip
        python36Packages.pillow

      ];
    })
  ];
  shellHook = ''
    # set SOURCE_DATE_EPOCH so that we can use python wheels
    SOURCE_DATE_EPOCH=$(date +%s)
    export LANG=en_US.UTF-8
    virtualenv venv
    source venv/bin/activate
    export LD_LIBRARY_PATH=${glfw}/lib:$LD_LIBRARY_PATH
    pip install glfw
    python setup.py develop
    export PATH=$PWD/venv/bin:$PATH
    export PYTHONPATH=$PWD
  '';
}

```
