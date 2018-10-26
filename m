From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.09] pythonPackages.pyarrow: fix running tests on hydra
Date: Fri, 26 Oct 2018 18:20:25 +0000
Message-ID: <49175.c433499424@nixpkgs.nixlore.dev>
In-Reply-To: <49175@nixpkgs.nixlore.dev>
References: <49175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49175#issuecomment-433499424
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49175&attempt_id=25462706-78e0-475c-b150-80b913bd1ff4)

Attempted: python2Packages.pyarrow, python3Packages.pyarrow

Partial log (click to expand)
```
    sep=r'\s{2,}', index_col=['cut', 'color', 'clarity'], header=0

pyarrow/tests/test_parquet.py::test_backwards_compatible_index_multi_level_some_named
  /build/apache-arrow-0.9.0/python/pyarrow/tests/test_parquet.py:1633: ParserWarning: Falling back to the 'python' engine because the 'c' engine does not support regex separators (separators > 1 char and different from '\s+' are interpreted as regex); you can avoid this warning by specifying engine='python'.
    sep=r'\s{2,}', index_col=['cut', 'color', 'clarity'], header=0

-- Docs: https://docs.pytest.org/en/latest/warnings.html
======== 616 passed, 76 skipped, 3 xfailed, 8 warnings in 53.14 seconds ========
/nix/store/k1wmja0l8qbi0d513q0j8di644xgad9k-python2.7-pyarrow-0.9.0
/nix/store/db1nsns6drw3maxlp18j739y5wcj06m2-python3.6-pyarrow-0.9.0
```
