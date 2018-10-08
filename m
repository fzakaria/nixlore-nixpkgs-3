From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: 0.10.0 -> 0.11.0
Date: Mon, 08 Oct 2018 17:38:01 +0000
Message-ID: <48059.c427919375@nixpkgs.nixlore.dev>
In-Reply-To: <48059@nixpkgs.nixlore.dev>
References: <48059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48059#issuecomment-427919375
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48059&attempt_id=b7896cd9-2924-44b2-b59e-a240bce90418)

Attempted: arrow-cpp, python2Packages.pyarrow, python3Packages.pyarrow

Partial log (click to expand)
```
  /nix/store/3pwdm1xqvyqj2y9hb0rvszj4jqjpdr2f-python3.6-pandas-0.23.4/lib/python3.6/site-packages/pandas/core/internals.py:312: FutureWarning: Using a non-tuple sequence for multidimensional indexing is deprecated; use `arr[tuple(seq)]` instead of `arr[seq]`. In the future this will be interpreted as an array index, `arr[np.array(seq)]`, which will result either in an error or a different result.
    return self.values[slicer]
  /nix/store/3pwdm1xqvyqj2y9hb0rvszj4jqjpdr2f-python3.6-pandas-0.23.4/lib/python3.6/site-packages/pandas/core/indexes/datetimelike.py:428: FutureWarning: Using a non-tuple sequence for multidimensional indexing is deprecated; use `arr[tuple(seq)]` instead of `arr[seq]`. In the future this will be interpreted as an array index, `arr[np.array(seq)]`, which will result either in an error or a different result.
    result = getitem(key)

-- Docs: https://docs.pytest.org/en/latest/warnings.html
 5 failed, 16897 passed, 1027 skipped, 11896 deselected, 37 xfailed, 2 xpassed, 10 warnings in 592.14 seconds
builder for '/nix/store/62v3rqb77cqxjrx6r7ln3fl3ii8yz885-python3.6-pandas-0.23.4.drv' failed with exit code 1
cannot build derivation '/nix/store/rylfkq2ahv7j8bdh7533lh3yr9afrl8s-python3.6-pyarrow-0.11.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/6gv7v99840pc4gqszjvwcbnhb7qhrgv6-arrow-cpp-0.11.0.drv', '/nix/store/cjqijh2wbcb9k0qnq3mg7al9a7g7p6ix-python2.7-pyarrow-0.11.0.drv', '/nix/store/rylfkq2ahv7j8bdh7533lh3yr9afrl8s-python3.6-pyarrow-0.11.0.drv' failed
```
