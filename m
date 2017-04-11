From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cartopy cannot find geos library
Date: Tue, 11 Apr 2017 06:59:39 +0000
Message-ID: <24805.c293169203@nixpkgs.nixlore.dev>
In-Reply-To: <24805@nixpkgs.nixlore.dev>
References: <24805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24805#issuecomment-293169203
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue here seems to be a bit different since `ctypes` or `cffi` doesn't seem to be used. The only references in `cartopy` to `geos` I can find are in `_trace.h` and `trace.pyx`. If Cython is used then `cartopy` should be able to find the library during runtime.

I took your Nix expression and built `cartopy` but got
```
$ python
Python 2.7.13 (default, Dec 17 2016, 20:05:07) 
[GCC 5.4.0] on linux2
Type "help", "copyright", "credits" or "license" for more information.
>>> import cartopy
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/h48zwwlpy3jf6idsql6svx5xzr32ayi7-python-2.7.13-env/lib/python2.7/site-packages/cartopy/__init__.py", line 23, in <module>
    import shapely.speedups
ImportError: No module named shapely.speedups
```
The NixOS version you mention is not a revision that is available via https://github.com/NixOS/nixpkgs/. What other changes did you make?
