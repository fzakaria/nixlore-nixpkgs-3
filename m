From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.09] pythonPackages.pyarrow: fix running tests on hydra
Date: Fri, 26 Oct 2018 18:16:59 +0000
Message-ID: <49175.c433498493@nixpkgs.nixlore.dev>
In-Reply-To: <49175@nixpkgs.nixlore.dev>
References: <49175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49175#issuecomment-433498493
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49175&attempt_id=a26094c4-1226-42d7-8d22-02c08a4ade27)

Attempted: python2Packages.pyarrow, python3Packages.pyarrow

Partial log (click to expand)
```
    sep=r'\s{2,}', index_col=['cut', 'color', 'clarity'], header=0

pyarrow/tests/test_parquet.py::test_backwards_compatible_index_multi_level_some_named
  /private/tmp/nix-build-python3.6-pyarrow-0.9.0.drv-0/apache-arrow-0.9.0/python/pyarrow/tests/test_parquet.py:1633: ParserWarning: Falling back to the 'python' engine because the 'c' engine does not support regex separators (separators > 1 char and different from '\s+' are interpreted as regex); you can avoid this warning by specifying engine='python'.
    sep=r'\s{2,}', index_col=['cut', 'color', 'clarity'], header=0

-- Docs: https://docs.pytest.org/en/latest/warnings.html
======== 617 passed, 75 skipped, 3 xfailed, 8 warnings in 16.17 seconds ========
/nix/store/rmdglr02x19bxcq3lxrsl9mgyjj1vk5n-python2.7-pyarrow-0.9.0
/nix/store/fiia4spnbzr6njr902id2m2glpxd33p7-python3.6-pyarrow-0.9.0
```
