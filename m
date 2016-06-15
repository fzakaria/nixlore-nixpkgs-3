From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python wheel package is "empty"
Date: Wed, 15 Jun 2016 12:27:23 +0000
Message-ID: <16243.c226172116@nixpkgs.nixlore.dev>
In-Reply-To: <16243@nixpkgs.nixlore.dev>
References: <16243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16243#issuecomment-226172116
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

where in the tree is i tried the following which doesnt have that as attribute
``` nix
with import <nixpkgs> {};
with pkgs;
with python27Packages;
stdenv.mkDerivation rec {
  name = "sentaku-test";
  src = null;
  buildInputs = [
    gitFull
    less
    ncurses
    openssh
    bpython
    sqlite
    setuptools_scm
    bootstrapped-pip
    pip
    wheel
    pytest
    flake8
    pygments
    sphinx
    requests
    selenium
    virtualenv
    watchdog
  ];

  shellHook=''
  export PS1="(${name}) \w \\$ \[$(tput sgr0)\]"
  export PYTHONPATH="$PYTHONPATH:./src"
  test() {
    py.test
  }

  build_docs() {
    sphinx-build -b html -d build/sphinx-doctrees docs build/htmldocs
  }

  autobuild_docs() {
    watchmedo shell-command docs src -R \
      -c 'sphinx-build -b html -d build/sphinx-doctrees docs build/htmldocs'
  }

  clean() {
    find -name \*.pyc -delete
    find -name __pycache__ -delete
    rm -rf build/sphinx-doctrees build/htmldocs
  }

  build_fresh_docs() {
    clean
    build_docs
  }

  test_clean() {
    clean
    test
  }

  '';
}
```
