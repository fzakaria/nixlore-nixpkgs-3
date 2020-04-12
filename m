From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpdf: 9.1.1 -> 10.0.0
Date: Sun, 12 Apr 2020 12:56:19 +0000
Message-ID: <84972.c612610056@nixpkgs.nixlore.dev>
In-Reply-To: <84972@nixpkgs.nixlore.dev>
References: <84972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84972#issuecomment-612610056
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review pr 84972 triggered a few errors
```
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/teto/.cache/nixpkgs-review/pr-84972/build.nix
note: keeping build directory '/tmp/nix-build-python3.8-pikepdf-1.10.2.drv-0'
builder for '/nix/store/gbxcpilr8agcz9fzlj8m45s7hwjx3mgr-python3.8-pikepdf-1.10.2.drv' failed with exit code 1; last 10 log lines:
      def test_minimum_qpdf_version():
          from pikepdf import _qpdf
      
  >       assert _qpdf.qpdf_version() >= '7.0.0'
  E       AssertionError: assert '10.0.0' >= '7.0.0'
  E        +  where '10.0.0' = <built-in method qpdf_version of PyCapsule object at 0x7ffff6e3e0c0>()
  E        +    where <built-in method qpdf_version of PyCapsule object at 0x7ffff6e3e0c0> = <module 'pikepdf._qpdf' from '/build/pikepdf-1.10.2/src/pikepdf/_qpdf.cpython-38-x86_64-linux-gnu.so'>.qpdf_version
  
  tests/test_sanity.py:27: AssertionError
  ================== 3 failed, 260 passed, 5 skipped in 20.08s ===================
note: keeping build directory '/tmp/nix-build-python3.7-pikepdf-1.10.2.drv-0'
builder for '/nix/store/jy20mqf4c9pci8d5lp6gl50x1d7nxnyn-python3.7-pikepdf-1.10.2.drv' failed with exit code 1; last 10 log lines:
      def test_minimum_qpdf_version():
          from pikepdf import _qpdf
      
  >       assert _qpdf.qpdf_version() >= '7.0.0'
  E       AssertionError: assert '10.0.0' >= '7.0.0'
  E        +  where '10.0.0' = <built-in method qpdf_version of PyCapsule object at 0x7fffe6d04d80>()
  E        +    where <built-in method qpdf_version of PyCapsule object at 0x7fffe6d04d80> = <module 'pikepdf._qpdf' from '/build/pikepdf-1.10.2/src/pikepdf/_qpdf.cpython-37m-x86_64-linux-gnu.so'>.qpdf_version
  
  tests/test_sanity.py:27: AssertionError
  ================== 3 failed, 260 passed, 5 skipped in 21.12s ===================
cannot build derivation '/nix/store/8z15b62wc5l1rzcfaxiaixlpsiyhhny3-ocrmypdf-9.6.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yjdrm75adpxnh0p0clpyc0vbsagglrig-env.drv': 3 dependencies couldn't be built
[7 built (2 failed), 84 copied (1181.5 MiB), 411.6 MiB DL]
error: build of '/nix/store/yjdrm75adpxnh0p0clpyc0vbsagglrig-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/84972
3 package failed to build:
ocrmypdf python37Packages.pikepdf python38Packages.pikepdf

4 package built:
cups-filters qpdf splix system-config-printer
```
