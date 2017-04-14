From: "husnoo" <husnoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cartopy cannot find geos library
Date: Fri, 14 Apr 2017 15:04:00 +0000
Message-ID: <24805.c294169619@nixpkgs.nixlore.dev>
In-Reply-To: <24805@nixpkgs.nixlore.dev>
References: <24805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24805#issuecomment-294169619
X-GitHub-Login: husnoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch! Apparently it's already being handled:
```
[nix-shell:~/data/analysis]$ find /nix/store/ | grep shapely | grep ".py$" | xargs grep libgeos_c.so
/nix/store/644s1aciw6c5mnqsy4l8ls5sca79iin5-python2.7-Shapely-1.5.15/lib/python2.7/site-packages/shapely/geos.py:    _lgeos = load_dll('geos_c', fallbacks=['/nix/store/6ln1621k5rmnvc92dmcyf18614py37va-geos-3.6.1/lib/libgeos_c.so'])
/nix/store/644s1aciw6c5mnqsy4l8ls5sca79iin5-python2.7-Shapely-1.5.15/lib/python2.7/site-packages/shapely/geos.py:        _lgeos = load_dll('geos_c', fallbacks=['/nix/store/6ln1621k5rmnvc92dmcyf18614py37va-geos-3.6.1/lib/libgeos_c.so'])
/nix/store/644s1aciw6c5mnqsy4l8ls5sca79iin5-python2.7-Shapely-1.5.15/lib/python2.7/site-packages/shapely/geos.py:    _lgeos = load_dll('geos_c', fallbacks=['/nix/store/6ln1621k5rmnvc92dmcyf18614py37va-geos-3.6.1/lib/libgeos_c.so'])
/nix/store/644s1aciw6c5mnqsy4l8ls5sca79iin5-python2.7-Shapely-1.5.15/lib/python2.7/site-packages/shapely/geos.py:    _lgeos = load_dll('geos_c', fallbacks=['/nix/store/6ln1621k5rmnvc92dmcyf18614py37va-geos-3.6.1/lib/libgeos_c.so'])
/nix/store/644s1aciw6c5mnqsy4l8ls5sca79iin5-python2.7-Shapely-1.5.15/lib/python2.7/site-packages/shapely/_buildcfg.py:                         fallbacks=['libgeos_c.so.1', 'libgeos_c.so'])
/nix/store/644s1aciw6c5mnqsy4l8ls5sca79iin5-python2.7-Shapely-1.5.15/lib/python2.7/site-packages/shapely/_buildcfg.py:                         fallbacks=['libgeos_c.so.1', 'libgeos_c.so'])
/nix/store/644s1aciw6c5mnqsy4l8ls5sca79iin5-python2.7-Shapely-1.5.15/lib/python2.7/site-packages/shapely/_buildcfg.py:                         fallbacks=['libgeos_c.so.1', 'libgeos_c.so'])
```
Further testing shows the cartopy library is working (or subtly broken, depending on whether or not I'm exercising the correct path...). So I guess the "Failed" is just sort of a warning, as it's falling back on the correct path:
```
>>> import shapely
>>> shapely.geos._lgeos._name
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
AttributeError: 'module' object has no attribute 'geos'
>>> import shapely.geometry
Failed `CDLL(libgeos_c.so.1)`
>>> shapely.geos._lgeos._name
'/nix/store/6ln1621k5rmnvc92dmcyf18614py37va-geos-3.6.1/lib/libgeos_c.so'
>>>
```
