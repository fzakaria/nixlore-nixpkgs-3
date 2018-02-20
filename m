From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Default integer size in Fortran
Date: Tue, 20 Feb 2018 00:41:22 +0000
Message-ID: <35208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35208
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
In Fortran the default size of an integer can be freely chosen to be either 4 or 8 byte. This leads to an ambiguity in API calls, which can not be easily seen when linking against a Fortran library. For example one can build an application with 8 byte default integer size and link against  library with 4 byte integer size. A derivation which does that will build flawlessly but crash on run time (unless a test catches the mistake). This lead for example to an issue with arpack (https://github.com/NixOS/nixpkgs/issues/33921). For many derivations it is not clearly visible if they are build with 4 or 8 byte integers and most of the time even only one version exists. However, to guarantee that an application is build properly one has to make sure that (1) all inputs are build with the same convention and (2) that the derivation knows which convention the build inputs are using. For example a C program that links against a fortran library does not use the fortran compiler as input but it needs to know which convention has been used.

The question now is how would one solve this in a clean nix way? It would be desirable to avoid or catch this type of problem already at build time.

### Proposal

1. _Decide what the default should be._
On x86_64-linux the default setting of the compiler is 4 byte integers. However, openblas at the moment assumes per default 8 byte integers and calls its 4 byte version openblasCompat.
2. _Create a wrapper for gfortran which changes the default to 8 byte (`-fdefault-integer-8`)_
By changing the input parameter of a derivation one can enforce either a 4 or 8 byte build. Although some derivations set this choice through configure this would at least cover some cases (and set the default on build time properly).
3. _Introduce a flag that indicates how a package was built._
~~Openblas already does that by setting `blas64`.  I propose to replace that flag by a more general flag like e.g. `ilp64` (https://en.wikipedia.org/wiki/64-bit_computing#64-bit_data_models) and use it in all derivations that use gfortran.~~ 
For blas/lapack this has been solved in https://github.com/NixOS/nixpkgs/pull/83888
4. _Using the above features, build all packages in two versions (or at least allow for it by override)_
Some packages might not work properly in the 8 byte version without patching (?)


Any thoughts on what would be the best way to resolve this ambiguity?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35208
