From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: fix numpy and scipy integration
Date: Fri, 07 Sep 2018 17:14:26 +0000
Message-ID: <46325.c419506744@nixpkgs.nixlore.dev>
In-Reply-To: <46325@nixpkgs.nixlore.dev>
References: <46325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46325#issuecomment-419506744
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46325&attempt_id=7e3648f9-210e-43ae-8221-9905f1af73c4)

Attempted: sage

Partial log (click to expand)
```
  File "/nix/store/dzmmc92gy7a30pyxqa8fj0mhak6yg3m5-python-2.7.15-env/lib/python2.7/site-packages/sage/matrix/__init__.py", line 2, in <module>
    import sage.matrix.args
  File "sage/matrix/args.pyx", line 25, in init sage.matrix.args
  File "/nix/store/dzmmc92gy7a30pyxqa8fj0mhak6yg3m5-python-2.7.15-env/lib/python2.7/site-packages/sage/matrix/matrix_space.py", line 46, in <module>
    from . import matrix_modn_sparse
  File "sage/matrix/matrix_integer_dense.pxd", line 10, in init sage.matrix.matrix_modn_sparse
ImportError: /nix/store/dzmmc92gy7a30pyxqa8fj0mhak6yg3m5-python-2.7.15-env/lib/python2.7/site-packages/sage/matrix/matrix_integer_dense.so: undefined symbol: cblas_daxpy
builder for '/nix/store/qhmwqri2gjx8mkd641jvc8i7s88maa64-sage-8.3.drv' failed with exit code 1
cannot build derivation '/nix/store/qk2x0s4c1n8fgdz74mzj1bwqk61k3dzn-sage-wrapper-8.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/qk2x0s4c1n8fgdz74mzj1bwqk61k3dzn-sage-wrapper-8.3.drv' failed
```
