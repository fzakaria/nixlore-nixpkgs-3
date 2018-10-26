From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pyarrow: fix running tests on hydra
Date: Fri, 26 Oct 2018 03:01:29 +0000
Message-ID: <49130.c433270890@nixpkgs.nixlore.dev>
In-Reply-To: <49130@nixpkgs.nixlore.dev>
References: <49130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49130#issuecomment-433270890
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49130&attempt_id=794adbed-398a-42fb-8226-26d3e4b07b6c)

Attempted: python2Packages.pyarrow, python3Packages.pyarrow

Partial log (click to expand)
```
    if left_value != right_value:

tests/test_parquet.py::test_coerce_timestamps
  /nix/store/2x3yfw2fyyp8gq52v0wa13p75lbwxqxd-python3.6-pandas-0.23.4/lib/python3.6/site-packages/pandas/core/dtypes/missing.py:431: FutureWarning: In the future, NAT != NAT will be True rather than False.
    if left_value != right_value:

-- Docs: https://docs.pytest.org/en/latest/warnings.html
== 1033 passed, 99 skipped, 6 xfailed, 3 warnings, 72 error in 74.25 seconds ===
builder for '/nix/store/pm4rpd017hm0hh7j2fm5k981301qdl19-python3.6-pyarrow-0.11.0.drv' failed with exit code 1
error: build of '/nix/store/fwyc9dr9g62pwgazgh4vdyrblsib0hvq-python2.7-pyarrow-0.11.0.drv', '/nix/store/pm4rpd017hm0hh7j2fm5k981301qdl19-python3.6-pyarrow-0.11.0.drv' failed
```
