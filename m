From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cligj: 0.4.0 -> 0.5.0
Date: Tue, 16 Oct 2018 22:49:51 +0000
Message-ID: <48584.c430428316@nixpkgs.nixlore.dev>
In-Reply-To: <48584@nixpkgs.nixlore.dev>
References: <48584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48584#issuecomment-430428316
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48584&attempt_id=4e22b3ac-ab41-448c-b501-dc84d2e36422)

Attempted: python36Packages.cligj, python27Packages.cligj, python27Packages.osmnx, python36Packages.osmnx, python27Packages.fiona, python36Packages.fiona, python36Packages.geopandas, python27Packages.geopandas

Partial log (click to expand)
```
    from fiona.ogrext import Iterator, ItemsIterator, KeysIterator
E   ImportError: dlopen(/nix/store/fa3f3dx68922dvsr1zs26d9sm847mii5-python3.6-Fiona-1.7.13/lib/python3.6/site-packages/fiona/ogrext.cpython-36m-darwin.so, 2): Symbol not found: _GEOSArea
E     Referenced from: /nix/store/3bi10k7irp9aazwyykb0lqddgp7d8rfn-libspatialite-4.3.0a/lib/libspatialite.7.dylib
E     Expected in: flat namespace
E    in /nix/store/3bi10k7irp9aazwyykb0lqddgp7d8rfn-libspatialite-4.3.0a/lib/libspatialite.7.dylib
!!!!!!!!!!!!!!!!!!! Interrupted: 16 errors during collection !!!!!!!!!!!!!!!!!!!
=========================== 16 error in 2.38 seconds ===========================
builder for '/nix/store/z35c16ddws9qmwcdax0zpcv52297zvqk-python3.6-geopandas-0.4.0.drv' failed with exit code 2
cannot build derivation '/nix/store/xkckh7y2f5qz95bygd4bvb8449cn52i0-python3.6-osmnx-0.8.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/6j5b8zqw992yfjmgkpg4sbfxdgmr5j4q-python2.7-osmnx-0.8.1.drv', '/nix/store/rcq2c0kjcyh852ai2vqci05mlpbkdf4s-python2.7-geopandas-0.4.0.drv', '/nix/store/xkckh7y2f5qz95bygd4bvb8449cn52i0-python3.6-osmnx-0.8.1.drv', '/nix/store/z35c16ddws9qmwcdax0zpcv52297zvqk-python3.6-geopandas-0.4.0.drv' failed
```
