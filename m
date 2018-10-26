From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pyarrow: fix running tests on hydra
Date: Fri, 26 Oct 2018 02:57:38 +0000
Message-ID: <49130.c433270278@nixpkgs.nixlore.dev>
In-Reply-To: <49130@nixpkgs.nixlore.dev>
References: <49130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49130#issuecomment-433270278
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49130&attempt_id=ff644583-4c7b-465c-bac8-f9a3ca81e04e)

Attempted: python2Packages.pyarrow, python3Packages.pyarrow

Partial log (click to expand)
```
    if left_value != right_value:

tests/test_parquet.py::test_coerce_timestamps
  /nix/store/db90qrmip6s01fp8sd6chv1lmg68a4iw-python3.6-pandas-0.23.4/lib/python3.6/site-packages/pandas/core/dtypes/missing.py:431: FutureWarning: In the future, NAT != NAT will be True rather than False.
    if left_value != right_value:

-- Docs: https://docs.pytest.org/en/latest/warnings.html
== 1031 passed, 101 skipped, 6 xfailed, 3 warnings, 72 error in 34.50 seconds ==
builder for '/nix/store/rn19axxdk88ls33sw7wimrbgmq4f5fpl-python3.6-pyarrow-0.11.0.drv' failed with exit code 1
error: build of '/nix/store/9lxgvwz4ndni1nqwq7mf5wbvjr808g1f-python2.7-pyarrow-0.11.0.drv', '/nix/store/rn19axxdk88ls33sw7wimrbgmq4f5fpl-python3.6-pyarrow-0.11.0.drv' failed
```
