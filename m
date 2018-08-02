From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.sumo: init at 1.0.9 ( And other packages that sumo depends on)
Date: Thu, 02 Aug 2018 13:31:27 +0000
Message-ID: <43260.c409926930@nixpkgs.nixlore.dev>
In-Reply-To: <43260@nixpkgs.nixlore.dev>
References: <43260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43260#issuecomment-409926930
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43260&attempt_id=ca8da3b1-f177-4f25-8b20-0cefcb03170f)

Attempted: python2.pkgs.sumo, python3.pkgs.sumo

Partial log (click to expand)
```
tests/groupby/test_filters.py::test_filter_and_transform_with_non_unique_float_index
  /nix/store/fpbrms71s182h8q8rppkkaqc9b9i21kl-python3.6-pandas-0.23.3/lib/python3.6/site-packages/pandas/core/indexes/base.py:3078: FutureWarning: elementwise comparison failed; returning scalar instead, but in the future will perform elementwise comparison
    return self._engine.get_loc(key)

-- Docs: http://doc.pytest.org/en/latest/warnings.html
 5 failed, 16889 passed, 1036 skipped, 11894 deselected, 37 xfailed, 2 xpassed, 6 warnings in 1524.88 seconds
builder for '/nix/store/v9g5l67xxd9vna2qljywd6kzkyihzkd7-python3.6-pandas-0.23.3.drv' failed with exit code 1
cannot build derivation '/nix/store/r0qb5bxdhly50jdgjbw612iiq832717n-python3.6-pymatgen-2018.6.27.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/r1a79yfax3g7w5jkr65xzi0i8qph9267-python3.6-sumo-1.0.9.drv': 1 dependencies couldn't be built
error: build of '/nix/store/62lmjjw5mcxg96wv7yxq2g8qgkhlfxjn-python2.7-sumo-1.0.9.drv', '/nix/store/r1a79yfax3g7w5jkr65xzi0i8qph9267-python3.6-sumo-1.0.9.drv' failed
```
