From: "vanschelven" <vanschelven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pytest-flask: init at 0.15.0
Date: Fri, 12 Jul 2019 07:54:52 +0000
Message-ID: <62665.rc302866970@nixpkgs.nixlore.dev>
In-Reply-To: <62665.rc302527811@nixpkgs.nixlore.dev>
References: <62665@nixpkgs.nixlore.dev> <62665.rc302527811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62665#discussion_r302866970
X-GitHub-Login: vanschelven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-flask/default.nix b/pkgs/development/python-modules/pytest-flask/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, buildPythonPackage, fetchPypi, pytest, flask, werkzeug, setuptools_scm }:
> +
> +buildPythonPackage rec {
> +  pname = "pytest-flask";
> +  version = "0.15.0";
> +
> +  src = fetchPypi {

I tried that, but failed:

```
  src = fetchFromGitHub {
    owner = "pytest-dev";
    repo = pname;
    rev = version;
    sha256 = "1yfy8bgmig83jhijbsgdyfgn4xpx45fg0qmrqaw2fadx96m3hh1v";
   };
```

the problem:

```
LookupError: setuptools-scm was unable to detect version for '/build/source'.

Make sure you're either building from a fully intact git repository or PyPI tarballs. Most other sources (such as GitHub's tarballs, a git checkout without the .git folder) don't contain the necessary metadata and will not work.

For example, if you're using pip, instead of https://github.com/user/proj/archive/master.zip use git+https://github.com/user/proj.git#egg=proj
builder for '/nix/store/9diyfam4lxdc6d2nbx0s54scwk2vs4rb-python3.7-pytest-flask-0.15.0.drv' failed with exit code 1
error: build of '/nix/store/9diyfam4lxdc6d2nbx0s54scwk2vs4rb-python3.7-pytest-flask-0.15.0.drv' failed
```
