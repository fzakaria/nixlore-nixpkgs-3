From: "desiderius" <desiderius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python-packages: Sphinx 1.2.3 - pypy 2.4 & 2.5 - ImportError: No module named pkg_resources
Date: Tue, 24 Feb 2015 13:29:09 +0000
Message-ID: <6548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6548
X-GitHub-Login: desiderius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package **pypy2.4-Sphinx-1.2.3** appears to be broken in the stable channel (as well as in the master branch of the repository with pypy 2.5).

My config.nix:
```
{
    packageOverrides = pkgs: with pkgs; {
        pypySphinxEnv = pkgs.myEnvFun {
        name = "pypySphinx";
        buildInputs = [
            pypy
            pypyPackages.sphinx
            ];
        };
    };
}
```
$ load-env-pypySphinx
$ sphinx-quickstart
```
Traceback (most recent call last):
  File "app_main.py", line 75, in run_toplevel
  File "/nix/store/9c3qjvkgpn34kvvg0zd3g46bjqdnxyb2-pypy2.4-Sphinx-1.2.3/bin/sphinx-quickstart", line 5, in <module>
from pkg_resources import load_entry_point
ImportError: No module named pkg_resources
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6548
