From: "charmoniumQ" <charmoniumQ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.pyarrow segmentation faults depening on import order
Date: Tue, 29 Dec 2026 10:15:24 +0000
Message-ID: <326230.c8182119094@nixpkgs.nixlore.dev>
In-Reply-To: <326230@nixpkgs.nixlore.dev>
References: <326230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326230#issuecomment-8182119094
X-GitHub-Login: charmoniumQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Status of the bug and related bugs

Note that the issue is present, even after updating to the tip of `nixpkgs-unstable`.

`flake.nix`
<pre>`
{
  inputs = {
    flake-utils = {
      url = "github:numtide/flake-utils";
    };
    nixpkgs = {
      url = github:NixOS/nixpkgs/nixpkgs-unstable;
    };
  };
  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        devShells = {
          default = pkgs.mkShell {
            buildInputs = [
              (pkgs.python314.withPackages (pypkgs: [
                pypkgs.scikit-learn
                pypkgs.numpy
                pypkgs.torch
                pypkgs.pyarrow
                pypkgs.polars
              ]))
              pkgs.gdb
            ];
          };
        };
      }
    );
}
`</pre>

`flake.lock`
<pre>`
{
  "nodes": {
    "flake-utils": {
      "inputs": {
        "systems": "systems"
      },
      "locked": {
        "lastModified": 1794427683,
        "narHash": "sha256-o7ey9gEilsxaifqJWnBDlYSKbNWYQYtKwDyXeZU2kaU=",
        "owner": "numtide",
        "repo": "flake-utils",
        "rev": "cd489559845d81f673a12885576016c65cbe9363",
        "type": "github"
      },
      "original": {
        "owner": "numtide",
        "repo": "flake-utils",
        "type": "github"
      }
    },
    "nixpkgs": {
      "locked": {
        "lastModified": 1798263493,
        "narHash": "sha256-Xzd94Vb2UCVgPn2bCJ3LAsga+oRiIb8/d8sUdNqcZNY=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "dc6ea0273c338051f4e9a3cbfc6f6525e1a04aa0",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixpkgs-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "root": {
      "inputs": {
        "flake-utils": "flake-utils",
        "nixpkgs": "nixpkgs"
      }
    },
    "systems": {
      "locked": {
        "lastModified": 1791244623,
        "narHash": "sha256-uuanbkFk8a313Zfrxdcz8Us/yQtaxNnKJtX8v0ZPpd8=",
        "owner": "nix-systems",
        "repo": "default",
        "rev": "d36eeed142f88b5a636f2e3856a53c61654cf29b",
        "type": "github"
      },
      "original": {
        "owner": "nix-systems",
        "repo": "default",
        "type": "github"
      }
    }
  },
  "root": "root",
  "version": 7
}
`</pre>

Interestingly, importing Polars followed by any of {Numpy, Scipy (scikit-learn imports Scipy), Torch, or PyArrow} can trigger the same crash. They all do memory allocations/deallocations using `new`/`delete` in their initialization code.

Even the following script reliably triggers the crash:
```py
import ctypes, ctypes.util
import polars
std = ctypes.CDLL(ctypes.util.find_library('stdc++'))
std._ZdlPvm.argtypes = [ctypes.c_void_p, ctypes.c_size_t]
p = std._Znwm(64)      # operator new(size_t)
std._ZdlPvm(p, 64)     # operator delete(p, sz)
# SIGSEGV
```
Appears to be same bug: pytorch/pytorch#124656, NixOS/nixpkgs#278106, pola-rs/polars#16028

## My theory of the bug

Consider the following three functions: `_Znwm` (operator new), `_ZdlPv` (operator unsized delete), and `_ZdlPvmp` (operator sized-delete).

1, `_Znwm` invokes `malloc@plt`, which defers to glibc. Jemalloc is not called, because it only exports the prefixed, `_rjem_malloc`.

  ```
  $ STD=/nix/store/gjb2z7ank9xbraf6q0yqbq17s2dily6s-gcc-16.2.0-lib/lib/libstdc++.so.6
  $ objdump -d $STD | grep -E -A9 '<(_Znwm)>:'
  00000000000ca320 <_Znwm>:
  ...snip
     ca337:       e8 94 90 fe ff          call   b33d0 <malloc@plt>
  ```
2. `_ZdlPv` (unsized delete) works the same way, but with `free@plt`.

  ```
  $ objdump -d $STD | grep -E -A2 '<(_ZdlPv)>:'
  00000000000c8330 <_ZdlPv>:
  ...snip
     c8334:       e9 27 bb fe ff          jmp    b3e60 <free@plt>
  ```
3. However, `_ZdlPvm` invokes `_ZdlPv@plt`, which normally invokes the above function, but Jemalloc does export `_ZdlPvm`, so we call that instead. Jemalloc now frees something Jemalloc never allocated. 💥

  ```
  $ objdump -d $STD | grep -E -A2 '<(_ZdlPvm)>:'
  00000000000c8340 <_ZdlPvm>:
  ...snip
     c8344:       e9 a7 b2 fe ff          jmp    b35f0 <_ZdlPv@plt>

  $ nm -D /nix/store/79hrnyrpfbsv3gsfx7chvbhlmq2cahxx-jemalloc-5.4.0/lib/libjemalloc.so.2 | grep -E '_ZdlPv$'
  000000000009cf00 T _ZdlPv
  ```
## My idea for the solution

The solution is to either build Polars with the default allocator (Polars can now do that <https://github.com/pola-rs/polars/issues/15542>) or compile jemalloc with `-fvisibliity=hidden`.

Also see: Jemalloc discussion of the new operator: jemalloc/jemalloc#202

_Note:_ I used AI to help figure out the problem. Wherever possible, I verified AI's theory myself.
