From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [wip] pyarrow darwin debug
Date: Wed, 24 Oct 2018 22:43:49 +0000
Message-ID: <49055.c432853467@nixpkgs.nixlore.dev>
In-Reply-To: <49055@nixpkgs.nixlore.dev>
References: <49055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49055#issuecomment-432853467
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49055&attempt_id=21af6ae2-c865-448b-bd3e-535f7163cc3c)

Attempted: python3Packages.pyarrow

Partial log (click to expand)
```
  /nix/store/i2a86rn0ashqnsgh0f9gj7kaxb772zw9-python3.6-pandas-0.23.4/lib/python3.6/site-packages/pandas/core/internals.py:312: FutureWarning: Using a non-tuple sequence for multidimensional indexing is deprecated; use `arr[tuple(seq)]` instead of `arr[seq]`. In the future this will be interpreted as an array index, `arr[np.array(seq)]`, which will result either in an error or a different result.
    return self.values[slicer]
  /nix/store/i2a86rn0ashqnsgh0f9gj7kaxb772zw9-python3.6-pandas-0.23.4/lib/python3.6/site-packages/pandas/core/indexes/datetimelike.py:428: FutureWarning: Using a non-tuple sequence for multidimensional indexing is deprecated; use `arr[tuple(seq)]` instead of `arr[seq]`. In the future this will be interpreted as an array index, `arr[np.array(seq)]`, which will result either in an error or a different result.
    result = getitem(key)

-- Docs: https://docs.pytest.org/en/latest/warnings.html
 5 failed, 16897 passed, 1027 skipped, 11896 deselected, 37 xfailed, 2 xpassed, 10 warnings in 615.13 seconds
builder for '/nix/store/4xw8mkbil3jmnjpr51bp78abrr76hk38-python3.6-pandas-0.23.4.drv' failed with exit code 1
cannot build derivation '/nix/store/fridzab52s62wqxxrkwb6ccm30x1k80q-python3.6-pyarrow-0.9.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/fridzab52s62wqxxrkwb6ccm30x1k80q-python3.6-pyarrow-0.9.0.drv' failed
```
