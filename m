From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyproj: 1.9.5.1 -> unstable-2018-11-13
Date: Sat, 24 Nov 2018 23:18:31 +0000
Message-ID: <50982.c441402978@nixpkgs.nixlore.dev>
In-Reply-To: <50982@nixpkgs.nixlore.dev>
References: <50982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50982#issuecomment-441402978
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50982&attempt_id=734841f2-1e50-45f0-936f-f4cc379bc5fa)

Attempted: pythonPackages.geopandas, python3Packages.geopandas

Partial log (click to expand)
```
    result = overlay(df1, df2, how=how, use_sindex=use_sindex)

geopandas/tests/test_types.py::TestSeries::()::test_select
  /build/source/geopandas/geoseries.py:131: FutureWarning: 'select' is deprecated and will be removed in a future release. You can use .loc[labels.map(crit)] as a replacement
    val = getattr(super(GeoSeries, self), mtd)(*args, **kwargs)

-- Docs: https://docs.pytest.org/en/latest/warnings.html
 301 passed, 14 skipped, 1 deselected, 7 xfailed, 38 warnings in 109.38 seconds
pytestcachePhase
error: build of '/nix/store/kwqxss6fidlks2i3vrwfiqkhkj2f7252-python3.7-geopandas-0.4.0.drv' failed
```
