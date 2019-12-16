From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python2.7-python-otr-1.2.0: Test failure: ImportError: No module named zope.interface
Date: Mon, 16 Dec 2019 17:47:43 +0000
Message-ID: <74619.c566167846@nixpkgs.nixlore.dev>
In-Reply-To: <74619@nixpkgs.nixlore.dev>
References: <74619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74619#issuecomment-566167846
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can always use the virtualenv escape hatch: https://nixos.wiki/wiki/Python#Emulating_virtualenv_with_nix-shell

You will need to do `pip install <pkgs>` to pull down what you are care about, but for the affected packages you should get an environment with them included.

I do this a lot for local development:
```
# shell.nix
let
  pkgs = import <nixpkgs> {};
  python = pkgs.python37;
  pythonPackages = python.pkgs;
in

mkShell {
  name = "pip-env";
  buildInputs = with pythonPackages; [
    # System requirements.
    readline

    # Python requirements (enough to get a virtualenv going).
    h5py
    jupyter
    requests
    typed-ast
    pandas
    virtualenvwrapper

    libffi
    openssl
    gcc
  ];
  src = null;
  shellHook = ''
    # Allow the use of wheels.
    SOURCE_DATE_EPOCH=$(date +%s)
    # Augment the dynamic linker path
    export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:${pkgs.ncurses}/lib
    VENV=master37env
    if test ! -d $VENV; then
      virtualenv $VENV
    fi
    source ./$VENV/bin/activate

    export PYTHONPATH=`pwd`/$VENV/${python.sitePackages}/:$PYTHONPATH
  '';
}
```
