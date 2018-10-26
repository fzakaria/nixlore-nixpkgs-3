From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pyarrow: fix running tests on hydra
Date: Fri, 26 Oct 2018 03:05:57 +0000
Message-ID: <49130.c433271566@nixpkgs.nixlore.dev>
In-Reply-To: <49130@nixpkgs.nixlore.dev>
References: <49130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49130#issuecomment-433271566
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49130&attempt_id=7bd59701-00e6-474c-af38-b2d0294290f0)

Attempted: python2Packages.pyarrow, python3Packages.pyarrow

Partial log (click to expand)
```
/nix/store/0m03fcr9sxgpm0njigjb6yicnd66y9ls-python2.7-JPype1-0.6.3/lib/python2.7/site-packages/jpype/_jvmfinder.py:97: OSError
=============================== warnings summary ===============================
pyarrow/tests/test_convert_pandas.py::TestListTypes::()::test_column_of_arrays
  /nix/store/xmj7jj18l6lvwpn5knl0vbxa2j3r0fj9-python2.7-pandas-0.23.4/lib/python2.7/site-packages/pandas/core/dtypes/missing.py:431: FutureWarning: In the future, NAT != NAT will be True rather than False.
    if left_value != right_value:

-- Docs: https://docs.pytest.org/en/latest/warnings.html
== 1030 passed, 102 skipped, 6 xfailed, 1 warnings, 72 error in 22.83 seconds ==
builder for '/nix/store/75ynn816d20s4yps442ad0ix7ak7qw6p-python2.7-pyarrow-0.11.0.drv' failed with exit code 1
error: build of '/nix/store/75ynn816d20s4yps442ad0ix7ak7qw6p-python2.7-pyarrow-0.11.0.drv', '/nix/store/9704w5q94686xz8jq957myz6fkzfyfaj-python3.6-pyarrow-0.11.0.drv' failed
```
