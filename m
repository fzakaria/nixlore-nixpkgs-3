From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: 0.10.0 -> 0.11.0
Date: Mon, 08 Oct 2018 17:13:22 +0000
Message-ID: <48059.c427911830@nixpkgs.nixlore.dev>
In-Reply-To: <48059@nixpkgs.nixlore.dev>
References: <48059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48059#issuecomment-427911830
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48059&attempt_id=a15570e8-3704-46f6-a8ab-0e905362877a)

Attempted: arrow-cpp, python2Packages.pyarrow, python3Packages.pyarrow

Partial log (click to expand)
```
  /nix/store/3pwdm1xqvyqj2y9hb0rvszj4jqjpdr2f-python3.6-pandas-0.23.4/lib/python3.6/site-packages/pandas/core/internals.py:312: FutureWarning: Using a non-tuple sequence for multidimensional indexing is deprecated; use `arr[tuple(seq)]` instead of `arr[seq]`. In the future this will be interpreted as an array index, `arr[np.array(seq)]`, which will result either in an error or a different result.
    return self.values[slicer]
  /nix/store/3pwdm1xqvyqj2y9hb0rvszj4jqjpdr2f-python3.6-pandas-0.23.4/lib/python3.6/site-packages/pandas/core/indexes/datetimelike.py:428: FutureWarning: Using a non-tuple sequence for multidimensional indexing is deprecated; use `arr[tuple(seq)]` instead of `arr[seq]`. In the future this will be interpreted as an array index, `arr[np.array(seq)]`, which will result either in an error or a different result.
    result = getitem(key)

-- Docs: https://docs.pytest.org/en/latest/warnings.html
 5 failed, 16897 passed, 1027 skipped, 11896 deselected, 37 xfailed, 2 xpassed, 10 warnings in 594.28 seconds
builder for '/nix/store/62v3rqb77cqxjrx6r7ln3fl3ii8yz885-python3.6-pandas-0.23.4.drv' failed with exit code 1
cannot build derivation '/nix/store/j2w2ixlsisx267jpj7j0d1iv0p5b9zxf-python3.6-pyarrow-0.11.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/4ijp9sc966w5s9345lzf9zxpipvpc23s-arrow-cpp-0.11.0.drv', '/nix/store/fyv6c49b96r8dybymdgqfnwwkjnn4hiq-python2.7-pyarrow-0.11.0.drv', '/nix/store/j2w2ixlsisx267jpj7j0d1iv0p5b9zxf-python3.6-pyarrow-0.11.0.drv' failed
```
