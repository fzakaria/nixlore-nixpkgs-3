From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.fiona: 1.7.13 -> 1.8a2
Date: Wed, 24 Oct 2018 15:54:55 +0000
Message-ID: <49021.c432716754@nixpkgs.nixlore.dev>
In-Reply-To: <49021@nixpkgs.nixlore.dev>
References: <49021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49021#issuecomment-432716754
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49021&attempt_id=396225b7-1956-408b-a762-d54931139522)

Attempted: python3Packages.fiona, python3Packages.geopandas, python2Packages.fiona, python2Packages.geopandas

Partial log (click to expand)
```
  /nix/store/qfdbglqq4rmjv33y3nhi5qlifgxyg34m-python3.6-pandas-0.23.4/lib/python3.6/site-packages/pandas/core/internals.py:312: FutureWarning: Using a non-tuple sequence for multidimensional indexing is deprecated; use `arr[tuple(seq)]` instead of `arr[seq]`. In the future this will be interpreted as an array index, `arr[np.array(seq)]`, which will result either in an error or a different result.
    return self.values[slicer]
  /nix/store/qfdbglqq4rmjv33y3nhi5qlifgxyg34m-python3.6-pandas-0.23.4/lib/python3.6/site-packages/pandas/core/indexes/datetimelike.py:428: FutureWarning: Using a non-tuple sequence for multidimensional indexing is deprecated; use `arr[tuple(seq)]` instead of `arr[seq]`. In the future this will be interpreted as an array index, `arr[np.array(seq)]`, which will result either in an error or a different result.
    result = getitem(key)

-- Docs: https://docs.pytest.org/en/latest/warnings.html
 5 failed, 16897 passed, 1027 skipped, 11896 deselected, 37 xfailed, 2 xpassed, 10 warnings in 594.79 seconds
builder for '/nix/store/k37vq3id2j6pmwr9dc64gghdk5yidw7x-python3.6-pandas-0.23.4.drv' failed with exit code 1
cannot build derivation '/nix/store/2spjckwpmv7ambb8p3gcqk32v8pqda7w-python3.6-geopandas-0.4.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/2spjckwpmv7ambb8p3gcqk32v8pqda7w-python3.6-geopandas-0.4.0.drv', '/nix/store/5y4kwynw6bv4khj0m99w66k4ckcs096r-python2.7-geopandas-0.4.0.drv' failed
```
