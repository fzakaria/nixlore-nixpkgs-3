From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] sage: fix build with networkx 3.7
Date: Fri, 25 Dec 2026 20:31:49 +0000
Message-ID: <607369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607369
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225203149.uCvyG7ld7jcdqXzJW3MRXN8LtNqKjiX_Vhc1oQQhTTU@z>

A number of sage's tests are failing because of https://github.com/networkx/networkx/pull/8499, e.g.
```
**********************************************************************
File "/nix/store/9jpqa4xab857p7s4difszlgqp5xi1ha5-sage-src-10.9/src/sage/graphs/generators/trees.pyx", line 448, in sage.graphs.generators.trees.RandomLobster
Failed example:
    G = graphs.RandomLobster(12, 0.7, 0.3)
Exception raised:
    Traceback (most recent call last):
      File "/nix/store/yax2h1pcaxfcqpgrzq3vy3cr8gggx7yl-python3-3.14.11-env/lib/python3.14/site-packages/sage/doctest/forker.py", line 724, in _run
        self.compile_and_execute(example, compiler, test.globs)
        ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
      File "/nix/store/yax2h1pcaxfcqpgrzq3vy3cr8gggx7yl-python3-3.14.11-env/lib/python3.14/site-packages/sage/doctest/forker.py", line 1148, in compile_and_execute
        exec(compiled, globs)
        ~~~~^^^^^^^^^^^^^^^^^
      File "<doctest sage.graphs.generators.trees.RandomLobster[0]>", line 1, in <module>
        G = graphs.RandomLobster(Integer(12), RealNumber('0.7'), RealNumber('0.3'))
      File "sage/graphs/generators/trees.pyx", line 481, in sage.graphs.generators.trees.RandomLobster
        return Graph(networkx.random_lobster(n, p, q, seed=seed),
      File "/nix/store/yax2h1pcaxfcqpgrzq3vy3cr8gggx7yl-python3-3.14.11-env/lib/python3.14/site-packages/networkx/__init__.py", line 62, in __getattr__
        raise AttributeError(f"module 'networkx' has no attribute '{name}'")
    AttributeError: module 'networkx' has no attribute 'random_lobster'
```
Fixed upstream here: https://github.com/sagemath/sage/pull/42835

Sage is also blocked by `python3Packages.lrcalc-python`, so I've put this on top of https://github.com/NixOS/nixpkgs/pull/607362 's branch for now.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/607369
base-commit: 05767c7dbcb38389b6cc8c93eb5a08ca36d38dd6
