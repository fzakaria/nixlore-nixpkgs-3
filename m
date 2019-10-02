From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapproxy: init at 1.12.0
Date: Wed, 02 Oct 2019 03:16:20 +0000
Message-ID: <68628.c537317633@nixpkgs.nixlore.dev>
In-Reply-To: <68628@nixpkgs.nixlore.dev>
References: <68628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68628#issuecomment-537317633
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done some checks in the source code regarding the usage of libraries. I found that:

* There's a `MAPPROXY_LIB_PATH` that can be used to add paths to C `.so` objects or dlls so that the system can load C libraries to bind to.
* The 2 C libraries that it makes use of are: `libproj` and `libgdal`. These are not necessary if the 2 python fallbacks are available: `pyproj` and `gdal`.

So in the example derivation I pasted above, it just has `pyproj` and `gdal`.

When I tried building locally with `nix-build`:
```nix
{
  pkgs ? (import (fetchTarball https://github.com/NixOS/nixpkgs-channels/archive/83e01aa5e48a9107f3b988c9d4c1c21d610626fb.tar.gz) {}),
  pythonPath ? "python37"
}:
  with pkgs;
  let
    python = lib.getAttrFromPath (lib.splitString "." pythonPath) pkgs;
  in
    python.pkgs.buildPythonPackage rec {
      pname = "MapProxy";
      version = "1.12.0";

      src = python.pkgs.fetchPypi {
        inherit pname version;
        sha256 = "622e3a7796ef861ba21e42231b49c18d00d75f03eaf3f01a2b7687be7568e2ec";
      };

      propagatedBuildInputs = with python.pkgs; [
        pillow
        pyyaml
        pyproj
        shapely
        gdal
        lxml
      ];

      doCheck = false;

      meta = with lib; {
        description = "MapProxy is an open source proxy for geospatial data";
        homepage = https://mapproxy.org/;
        license = licenses.asl20;
        maintainers = with maintainers; [ rakesh4g ];
      };
    }
```
Every works fine. But I use the `callPackage` pattern required by `python-modules` in Nixpkgs, I end up with this error:
```sh
nix-build ./default.nix --attr pkgs.python3Packages.mapproxy
```
```
»» ~/Projects/nixpkgs
 ♖ ./result/bin/mapproxy-util --version
Traceback (most recent call last):
  File "/nix/store/3vbi2pfcf9bh0x535k78ln9p371xd7h5-python3.7-MapProxy-1.12.0/bin/.mapproxy-util-wrapped", line 7, in <module>
    from mapproxy.script.util import main
  File "/nix/store/3vbi2pfcf9bh0x535k78ln9p371xd7h5-python3.7-MapProxy-1.12.0/lib/python3.7/site-packages/mapproxy/script/util.py", line 28, in <module>
    from mapproxy.script.conf.app import config_command
  File "/nix/store/3vbi2pfcf9bh0x535k78ln9p371xd7h5-python3.7-MapProxy-1.12.0/lib/python3.7/site-packages/mapproxy/script/conf/app.py", line 32, in <module>
    from .sources import sources
  File "/nix/store/3vbi2pfcf9bh0x535k78ln9p371xd7h5-python3.7-MapProxy-1.12.0/lib/python3.7/site-packages/mapproxy/script/conf/sources.py", line 17, in <module>
    from mapproxy.srs import SRS
  File "/nix/store/3vbi2pfcf9bh0x535k78ln9p371xd7h5-python3.7-MapProxy-1.12.0/lib/python3.7/site-packages/mapproxy/srs.py", line 26, in <module>
    from mapproxy.proj import Proj, transform, set_datapath
  File "/nix/store/3vbi2pfcf9bh0x535k78ln9p371xd7h5-python3.7-MapProxy-1.12.0/lib/python3.7/site-packages/mapproxy/proj.py", line 262, in <module>
    raise ImportError('could not find libproj or pyproj')
ImportError: could not find libproj or pyproj
```
