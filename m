From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [wip] pyarrow darwin debug
Date: Fri, 26 Oct 2018 02:16:30 +0000
Message-ID: <49055.c433263879@nixpkgs.nixlore.dev>
In-Reply-To: <49055@nixpkgs.nixlore.dev>
References: <49055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49055#issuecomment-433263879
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49055&attempt_id=86ef1025-7a08-4348-9258-50318e1124df)

Attempted: python3Packages.pyarrow

Partial log (click to expand)
```
tests/test_parquet.py::test_backwards_compatible_index_multi_level_named
  /private/tmp/nix-build-python3.6-pyarrow-0.9.0.drv-0/apache-arrow-0.9.0/python/tests/test_parquet.py:1607: ParserWarning: Falling back to the 'python' engine because the 'c' engine does not support regex separators (separators > 1 char and different from '\s+' are interpreted as regex); you can avoid this warning by specifying engine='python'.
    sep=r'\s{2,}', index_col=['cut', 'color', 'clarity'], header=0

tests/test_parquet.py::test_backwards_compatible_index_multi_level_some_named
  /private/tmp/nix-build-python3.6-pyarrow-0.9.0.drv-0/apache-arrow-0.9.0/python/tests/test_parquet.py:1633: ParserWarning: Falling back to the 'python' engine because the 'c' engine does not support regex separators (separators > 1 char and different from '\s+' are interpreted as regex); you can avoid this warning by specifying engine='python'.
    sep=r'\s{2,}', index_col=['cut', 'color', 'clarity'], header=0

-- Docs: https://docs.pytest.org/en/latest/warnings.html
======== 617 passed, 75 skipped, 3 xfailed, 8 warnings in 13.53 seconds ========
```
