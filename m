From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Ulauncher
Date: Sat, 02 Mar 2019 23:00:24 +0000
Message-ID: <51049.c468968727@nixpkgs.nixlore.dev>
In-Reply-To: <51049@nixpkgs.nixlore.dev>
References: <51049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51049#issuecomment-468968727
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `ImportError: no package named gi` means that the [pgi python module](https://github.com/pygobject/pgi) is missing.

I'm working on creating a [derivation to package pgi](https://gist.github.com/aaronduino/41b34393fc04d40286ec52db69da56d1).

I've run into https://github.com/NixOS/nixpkgs/issues/7307, meaning that I needed to make [a patch](https://gist.github.com/aaronduino/41b34393fc04d40286ec52db69da56d1#file-cdll-patch) to load a few libraries with using _absolute_ paths.

I'm using [the following](https://gist.github.com/aaronduino/41b34393fc04d40286ec52db69da56d1#file-pgi-nix-L17-L24) to apply the patches:
```
patches = [
  (substituteAll {
    src = ./cdll.patch;
    ext = stdenv.hostPlatform.extensions.sharedLibrary;
    glib = glib.out;
    girepository = gnome3.gobjectIntrospection.out;
  })
];
```
Applying the patches is the only way I was able to manage getting `pgi` to build.

The patch was applied with `substituteAll` during build time. During runtime, however, the patch was applied, but without substitutions:
```
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "pgi/__init__.py", line 10, in <module>
    from .importer import require_version, get_required_version
  File "pgi/importer.py", line 15, in <module>
    from .clib.gir import GIRepository
  File "pgi/clib/gir/__init__.py", line 8, in <module>
    from .giargument import GIArgument
  File "pgi/clib/gir/giargument.py", line 9, in <module>
    from ..glib import gboolean, gint8, guint8, gint16, guint16, gint32, guint32
  File "pgi/clib/glib.py", line 16, in <module>
    _glib = find_library("glib-2.0")
  File "pgi/clib/_utils.py", line 106, in find_library
    _internal[name] = CDLL(path)
  File "/nix/store/8s2bnyl956lhfcjmrrjy5albjki9i9vl-python-2.7.15-env/lib/python2.7/ctypes/__init__.py", line 366, in __init__
    self._handle = _dlopen(self._name, mode)
OSError: @glib@/lib/libglib-2.0@ext@: cannot open shared object file: No such file or directory
```
How do we get the patch substitutions working for runtime?
