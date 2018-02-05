From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypy3: init at 6.0.0
Date: Mon, 05 Feb 2018 05:41:39 +0000
Message-ID: <34066.c362987119@nixpkgs.nixlore.dev>
In-Reply-To: <34066@nixpkgs.nixlore.dev>
References: <34066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34066#issuecomment-362987119
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While at it:
>
> ```
> sitePackages = "lib/${libPrefix}/site-packages";
> ```
@FRidh Changed, but I think something’s wrong here, or at least incomplete? Before:
```console
$ NIX_PATH="nixpkgs=$HOME/nixpkgs" nix-shell --pure -p 'pypy.withPackages (ps: [ps.setuptools])' --run 'pypy -c "import setuptools"'
Traceback (most recent call last):
  File "<module>", line 1, in <module>
ImportError: No module named setuptools
```
After:
```console
$ NIX_PATH="nixpkgs=$HOME/nixpkgs" nix-shell --pure -p 'pypy.withPackages (ps: [ps.setuptools])' --run 'pypy -m setuptools'
these derivations will be built:
  /nix/store/nd18yl4wldiqbd0wx00wzn3k6b78138v-pypy2.7-setuptools-38.4.0.drv
  /nix/store/ar45rxvkch12hbcwf2imfs0891yblfjk-pypy-5.10.0-env.drv
building path(s) ‘/nix/store/a30dxjrbb8j04aq80cknk6m8x8nv1p5p-pypy2.7-setuptools-38.4.0’
[…]
Checking .pth file support in /nix/store/a30dxjrbb8j04aq80cknk6m8x8nv1p5p-pypy2.7-setuptools-38.4.0/site-packages/
/nix/store/j8ad3byf8pb8niqnwf38bf6q6rzb64ww-pypy-5.10.0/bin/pypy -E -c pass
TEST FAILED: /nix/store/a30dxjrbb8j04aq80cknk6m8x8nv1p5p-pypy2.7-setuptools-38.4.0/site-packages/ does NOT support .pth files
error: bad install directory or PYTHONPATH

You are attempting to install a package to a directory that is not
on PYTHONPATH and which Python does not read ".pth" files from.  The
installation directory you specified (via --install-dir, --prefix, or
the distutils default setting) was:

    /nix/store/a30dxjrbb8j04aq80cknk6m8x8nv1p5p-pypy2.7-setuptools-38.4.0/site-packages/

and your PYTHONPATH environment variable currently contains:

    '/nix/store/a30dxjrbb8j04aq80cknk6m8x8nv1p5p-pypy2.7-setuptools-38.4.0/lib/pypy2.7/site-packages:/nix/store/j8ad3byf8pb8niqnwf38bf6q6rzb64ww-pypy-5.10.0/lib/pypy2.7/site-packages:/nix/store/j8ad3byf8pb8niqnwf38bf6q6rzb64ww-pypy-5.10.0/lib/pypy2.7/site-packages'

Here are some of your options for correcting the problem:

* You can choose a different installation directory, i.e., one that is
  on PYTHONPATH or supports .pth files

* You can add the installation directory to the PYTHONPATH environment
  variable.  (It must then also be on PYTHONPATH whenever you run
  Python and want to use the package(s) you are installing.)

* You can set up the installation directory to support ".pth" files by
  using one of the approaches described here:

  https://setuptools.readthedocs.io/en/latest/easy_install.html#custom-installation-locations


Please make the appropriate changes for your system and try again.
builder for ‘/nix/store/nd18yl4wldiqbd0wx00wzn3k6b78138v-pypy2.7-setuptools-38.4.0.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/ar45rxvkch12hbcwf2imfs0891yblfjk-pypy-5.10.0-env.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/ar45rxvkch12hbcwf2imfs0891yblfjk-pypy-5.10.0-env.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```
