From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.lrcalc: rename from python3Packages.lrcalc-python, fix build
Date: Fri, 25 Dec 2026 20:12:46 +0000
Message-ID: <607362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607362
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225201246.krMH1IUznn_6X-wpVrq8vaz8L-e3lEzUxHUtwEChcKQ@z>

Seen failing here: https://hydra.nixos.org/build/358313206

Caused (indirectly) by https://github.com/NixOS/nixpkgs/pull/591501, namely this change: https://github.com/NixOS/nixpkgs/pull/591501/changes#diff-c263b18f23de7c1f00ed846783c3b977718aae8cdfdd89fc82adcf365d1d8beb

The Python project's name is "lrcalc". This is a little annoying in that it leads to a conflict between `pkgs.lrcalc` and `python3Packages.lrcalc`.

The only dependent that might care about this is sage. I have not been able to build sage successfully :( but the failing tests don't seem related to lrcalc and I think dropping `pkgs.lrcalc` from sagelib's `propagatedBuildInputs` is fine:
```
----------------------------------------------------------------------
../nix/store/2zc392wnfcjzqrkl1zbahpp0by53w5g1-sage-with-env-10.9/bin/sage -t --long --warn-long 30.0 --random-seed=140560567376489355478200968174081941795 /nix/store/9jpqa4xab857p7s4difszlgqp5xi1ha5-sage-sr
c-10.9/src/sage/graphs/generators/trees.pyx  # 13 doctests failed
../nix/store/2zc392wnfcjzqrkl1zbahpp0by53w5g1-sage-with-env-10.9/bin/sage -t --long --warn-long 30.0 --random-seed=140560567376489355478200968174081941795 /nix/store/9jpqa4xab857p7s4difszlgqp5xi1ha5-sage-sr
c-10.9/src/sage/graphs/generic_graph.py  # 4 doctests failed
../nix/store/2zc392wnfcjzqrkl1zbahpp0by53w5g1-sage-with-env-10.9/bin/sage -t --long --warn-long 30.0 --random-seed=140560567376489355478200968174081941795 /nix/store/9jpqa4xab857p7s4difszlgqp5xi1ha5-sage-sr
c-10.9/src/sage/graphs/graph.py  # 3 doctests failed
../nix/store/2zc392wnfcjzqrkl1zbahpp0by53w5g1-sage-with-env-10.9/bin/sage -t --long --warn-long 30.0 --random-seed=140560567376489355478200968174081941795 /nix/store/9jpqa4xab857p7s4difszlgqp5xi1ha5-sage-sr
c-10.9/src/sage/graphs/graph_list.py  # 3 doctests failed
----------------------------------------------------------------------
Total time for all tests: 1478.8 seconds
    cpu time: 4743.9 seconds
    cumulative wall time: 4632.1 seconds
Features detected for doctesting: brial,cddexec_gmp,conway_polynomials,cvxopt,database_cremona_mini_ellcurve,database_ellcurves,database_graphs,fpylll,gap_package_atlasrep,gap_package_polenta,gap_package_po
lycyclic,gfan,giac,jupyter_sphinx,lrcalc_python,mpmath,nauty,networkx,numpy,palp,pexpect,pillow,polytopes_db,pplpy,primecountpy,ptyprocess,pyparsing,rpy2,rubiks,sage.combinat,sage.geometry.polyhedron,sage.g
raphs,sage.groups,sage.libs.braiding,sage.libs.ecl,sage.libs.flint,sage.libs.gap,sage.libs.homfly,sage.libs.linbox,sage.libs.m4ri,sage.libs.ntl,sage.libs.pari,sage.libs.singular,sage.misc.cython,sage.modula
r,sage.modules,sage.numerical.mip,sage.plot,sage.rings.complex_double,sage.rings.finite_rings,sage.rings.function_field,sage.rings.number_field,sage.rings.padics,sage.rings.real_double,sage.rings.real_mpfr,
sage.schemes,sage.symbolic,scipy,singular,sphinx,sympy,threejs
```
I believe these failing tests are caused by the networkx bump to 3.7, see https://github.com/networkx/networkx/pull/8499 and https://github.com/sagemath/sage/pull/42835.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/607362
base-commit: 21508d947231c28e50f6fb6f302aa0b080127aae
