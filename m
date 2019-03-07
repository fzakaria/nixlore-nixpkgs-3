From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-env -iA nixos.python36Packages.cozy fails to install
Date: Thu, 07 Mar 2019 15:31:05 +0000
Message-ID: <57028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57028
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue descriptionf
fails in igraph

testMSTofGRG (igraph.test.homepage.HomepageExampleTests) ... ok

======================================================================
ERROR: testFormula (igraph.test.generators.GeneratorTests)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/python-igraph-0.7.1.post6/build/lib.linux-x86_64-3.6/igraph/test/generators.py", line 72, in testFormula
    g = Graph.Formula(formula)
  File "/build/python-igraph-0.7.1.post6/build/lib.linux-x86_64-3.6/igraph/formula.py", line 209, in construct_graph_from_formula
    for start_names, end_names, arrowheads in generate_edges(part):
  File "/build/python-igraph-0.7.1.post6/build/lib.linux-x86_64-3.6/igraph/formula.py", line 90, in generate_edges
    raise SyntaxError(msg)
  File "<string>", line None
SyntaxError: invalid token found in edge specification: A

======================================================================
ERROR: testCohesiveBlocks2 (igraph.test.decomposition.CohesiveBlocksTests)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/python-igraph-0.7.1.post6/build/lib.linux-x86_64-3.6/igraph/test/decomposition.py", line 329, in testCohesiveBlocks2
    g = Graph.Formula("1-2:3:4:5:6, 2-3:4:5:7, 3-4:6:7, 4-5:6:7, "
  File "/build/python-igraph-0.7.1.post6/build/lib.linux-x86_64-3.6/igraph/formula.py", line 209, in construct_graph_from_formula
    for start_names, end_names, arrowheads in generate_edges(part):
  File "/build/python-igraph-0.7.1.post6/build/lib.linux-x86_64-3.6/igraph/formula.py", line 90, in generate_edges
    raise SyntaxError(msg)
  File "<string>", line None
SyntaxError: invalid token found in edge specification: 1-2:3:4:5:6

----------------------------------------------------------------------
Ran 307 tests in 8.022s

FAILED (errors=2, skipped=3)
Test failed: <unittest.runner.TextTestResult run=307 errors=2 failures=0>
Build type: dynamic extension
Include path: /nix/store/mqwgb89qhw6bzpnz6y8ck0axz5brqy4l-igraph/include/igraph
Library path: /nix/store/mqwgb89qhw6bzpnz6y8ck0axz5brqy4l-igraph/lib
Runtime library path:
Linked dynamic libraries: igraph
Linked static libraries:
Extra compiler options:
Extra linker options:
error: Test failed: <unittest.runner.TextTestResult run=307 errors=2 failures=0>
builder for '/nix/store/vrwaljq2dvbzlsd993f24cl6bxpbpvm2-python3.6-python-igraph-0.7.1.post6.drv' failed with exit code 1
cannot build derivation '/nix/store/pnwybfk338gfl00snnrf9n2980cwk58s-python3.6-cozy-2.0a1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/pnwybfk338gfl00snnrf9n2980cwk58s-python3.6-cozy-2.0a1.drv' failed

### Steps to reproduce

nix-env -iA nixos.python36Packages.cozy

## Technical details
 nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.26, NixOS, 18.09.2318.4c089d328fe (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2318.4c089d328fe"`
 - channels(mog): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57028
