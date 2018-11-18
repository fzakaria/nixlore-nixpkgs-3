From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.plotly: 3.3.0 -> 3.4.0
Date: Sun, 18 Nov 2018 20:51:47 +0000
Message-ID: <50605.c439724801@nixpkgs.nixlore.dev>
In-Reply-To: <50605@nixpkgs.nixlore.dev>
References: <50605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50605#issuecomment-439724801
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50605&attempt_id=6286330f-2e45-412f-9858-587cb8e17032)

Attempted: python27Packages.plotly, python27Packages.cufflinks, python36Packages.cufflinks

Partial log (click to expand)
```
  /nix/store/qfdbglqq4rmjv33y3nhi5qlifgxyg34m-python3.6-pandas-0.23.4/lib/python3.6/site-packages/pandas/core/internals.py:312: FutureWarning: Using a non-tuple sequence for multidimensional indexing is deprecated; use `arr[tuple(seq)]` instead of `arr[seq]`. In the future this will be interpreted as an array index, `arr[np.array(seq)]`, which will result either in an error or a different result.
    return self.values[slicer]
  /nix/store/qfdbglqq4rmjv33y3nhi5qlifgxyg34m-python3.6-pandas-0.23.4/lib/python3.6/site-packages/pandas/core/indexes/datetimelike.py:428: FutureWarning: Using a non-tuple sequence for multidimensional indexing is deprecated; use `arr[tuple(seq)]` instead of `arr[seq]`. In the future this will be interpreted as an array index, `arr[np.array(seq)]`, which will result either in an error or a different result.
    result = getitem(key)

-- Docs: https://docs.pytest.org/en/latest/warnings.html
 5 failed, 16897 passed, 1027 skipped, 11896 deselected, 37 xfailed, 2 xpassed, 10 warnings in 593.56 seconds
builder for '/nix/store/k37vq3id2j6pmwr9dc64gghdk5yidw7x-python3.6-pandas-0.23.4.drv' failed with exit code 1
cannot build derivation '/nix/store/rx1cj9g5r7qbiqdj8i0smnaq8jp573gf-python3.6-cufflinks-0.13.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/8nyzq8ggwk3bfjzz4bqiyjssb20n2d0j-python2.7-cufflinks-0.13.0.drv', '/nix/store/rx1cj9g5r7qbiqdj8i0smnaq8jp573gf-python3.6-cufflinks-0.13.0.drv' failed
```
