From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python virtualenv not working because of sys.prefix mismatch
Date: Thu, 21 May 2020 17:51:37 +0000
Message-ID: <66366.c632251466@nixpkgs.nixlore.dev>
In-Reply-To: <66366@nixpkgs.nixlore.dev>
References: <66366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66366#issuecomment-632251466
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, i noticed this as well while trying to `mkShell` an environment for building `servo`....

There seems to be great confusion about `virtualenv` and `venv`, therefore this SO [What is the difference between venv, pyvenv, pyenv, virtualenv, virtualenvwrapper, pipenv, etc?](https://stackoverflow.com/questions/41573587/what-is-the-difference-between-venv-pyvenv-pyenv-virtualenv-virtualenvwrappe) shall shed some light.

Also, while digging deeper, i  noticed the `virtualenv` pkg in `nixpkgs` is *four* major versions behind upstream.

Updating `virtualenv` with
```nix
{ pkgs ? import <nixpkgs> {} }:

let
  virtualenv = pkgs.python3Packages.virtualenv.overridePythonAttrs (old: rec {
    pname = "virtualenv";
    version = "20.0.21";

    src = pkgs.python3Packages.fetchPypi {
      inherit pname version;
      sha256 = "1kxnxxwa25ghlkpyrxa8pi49v87b7ps2gyla7d1h6kbz9sfn45m1";
    };

    propagatedBuildInputs = with pkgs.python3Packages; [
      appdirs distlib filelock setuptools_scm six contextlib2 importlib-metadata
      importlib-resources pathlib2
    ];

    patches = [];
  });

  python3WithPackages = pkgs.python3.withPackages (python3Pkgs: with python3Pkgs; [
    virtualenv
    # other python packages you want
  ]);
in
pkgs.mkShell {
  nativeBuildInputs = [ python3WithPackages ];
}
```
makes this error `ERROR: It thinks sys.prefix is ...` go away
