From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: 0.9.0 -> 0.10.0
Date: Thu, 04 Oct 2018 00:41:49 +0000
Message-ID: <47832.c426848515@nixpkgs.nixlore.dev>
In-Reply-To: <47832@nixpkgs.nixlore.dev>
References: <47832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47832#issuecomment-426848515
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47832&attempt_id=0d13c567-d7b1-493e-9786-592af0706c2b)

Attempted: arrow-cpp, parquet-cpp, python2Packages.pyarrow, python3Packages.pyarrow

Partial log (click to expand)
```
  /nix/store/3pwdm1xqvyqj2y9hb0rvszj4jqjpdr2f-python3.6-pandas-0.23.4/lib/python3.6/site-packages/pandas/core/internals.py:312: FutureWarning: Using a non-tuple sequence for multidimensional indexing is deprecated; use `arr[tuple(seq)]` instead of `arr[seq]`. In the future this will be interpreted as an array index, `arr[np.array(seq)]`, which will result either in an error or a different result.
    return self.values[slicer]
  /nix/store/3pwdm1xqvyqj2y9hb0rvszj4jqjpdr2f-python3.6-pandas-0.23.4/lib/python3.6/site-packages/pandas/core/indexes/datetimelike.py:428: FutureWarning: Using a non-tuple sequence for multidimensional indexing is deprecated; use `arr[tuple(seq)]` instead of `arr[seq]`. In the future this will be interpreted as an array index, `arr[np.array(seq)]`, which will result either in an error or a different result.
    result = getitem(key)

-- Docs: https://docs.pytest.org/en/latest/warnings.html
 5 failed, 16897 passed, 1027 skipped, 11896 deselected, 37 xfailed, 2 xpassed, 10 warnings in 590.84 seconds
builder for '/nix/store/62v3rqb77cqxjrx6r7ln3fl3ii8yz885-python3.6-pandas-0.23.4.drv' failed with exit code 1
cannot build derivation '/nix/store/iaf499nwxn18hshaz09c4f6667d1ps97-python3.6-pyarrow-0.10.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/iaf499nwxn18hshaz09c4f6667d1ps97-python3.6-pyarrow-0.10.0.drv', '/nix/store/zfd2syn1hvazx6j13yr2c2q6rhxkbz92-python2.7-pyarrow-0.10.0.drv' failed
```
