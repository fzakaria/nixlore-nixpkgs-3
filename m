From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/59] Reworking test infrastructure
Date: Wed, 31 Aug 2016 05:13:52 +0000
Message-ID: <18142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18142
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated the PR description and title on 2016/09/03 according to current state.
### Motivation for this change

This PR has the following goals:
- make Nix tests easier to work with (`callTest` and `nix-run-test`)
- Allow module maintainers to have better control of module tests by tying the tests to the modules, and putting the test file in a folder of their liking.
### Main improvements
- Simpler test infrastructure, tests are just a function
- Tests are not tied to `make-test.nix` anymore, and can be run from anywhere
- Relationship between tests and modules, maintainership is improved as tests and modules can be in the same/close folders
- `nix-run-test` command
- moved `callTest` to `lib`, so it can easily be called from custom projects
### Changes
- Adds a new `meta.tests` attribute to modules
- Add a new `callTest` function that has a wider use range than the previous one
- Removes previous `callTest`, `callSubTests` as their functionality is superseded by the new `callTest`
- Move `callTest` to `lib.testing` so it can easily be called from other places than `release.nix`
- Move all module related tests to the module `meta.tests` attributes
- Modules related tests are in `tests.module` subset of `release.nix`
- Simplify test files by removing the need of calling `makeTest` in test files, test files should be a test set, a set of test sets, or a test derivation
- Some test related files that were in `nixos/lib`, namely `test-driver/*` and `testing.nix`, are relocated in `lib/testing`
- A new `nix-run-test` command had been added to run test in an easy way
- Manual has been updated accordingly to the changes
- Removes unneeded `nixos/tests/make-test.nix`
### Possibly controversial changes
- Removes previous `callTest`, `callSubTests` as their functionality is superseded by the new `callTest`
- Some test related files that were in `nixos/lib`, namely `test-driver/*` and `testing.nix`, are relocated in `lib/testing`
- Removes unneeded `nixos/tests/make-test.nix`
### How it works
#### modules

`meta.tests` is a new attribute of modules that takes a set of tests.
Key is the set name, value is the test file, eg:

```
  meta.tests = {
    containers-ipv4       = ./tests/containers-ipv4.nix;
    containers-ipv6       = ./tests/containers-ipv6.nix;
    containers-bridge     = ./tests/containers-bridge.nix;
    containers-imperative = ./tests/containers-imperative.nix;
    containers-extra_veth = ./tests/containers-extra_veth.nix;
  };
```
#### release.nix

In `release.nix`, module tests are gathered with the `moduleTests` function, and added in the `tests.module` set.
Problematic tests can be blacklisted by adding their name to the `blacklistedModuleTests` list.

``` nix
blacklistedModuleTests = [ "postgis" ];
```

Module tests can be run like any other tests, eg:

```
$ nix-build -A tests.module.panamax ./nixos/release.nix
```

The `moduleTests` accept a set argument to set arguments on dedicated tests if needed.

```
  tests.module = moduleTests {
    cadvisor = { systems = [ "x86_64-linux" ]; };
    kubernetes = { systems = [ "x86_64-linux" ]; };
    docker = { systems = [ "x86_64-linux" ]; };
    dockerRegistry = { systems = [ "x86_64-linux" ]; };
    etcd = { systems = [ "x86_64-linux" ]; };
    fleet = { systems = [ "x86_64-linux" ]; };
    panamax = { systems = [ "x86_64-linux" ]; };
  };
```
#### callTest

`callTest` has been reworked to accept test sets, set of tests sets or test derivations.
Also, there is no need to use `makeTest` in the test files anymore.

A new `lib` subset, `lib.testing` was added. `lib.testing` expose only the `callTest` function.

This change make `callTest` a part of `lib`, so it can be called from places other than `release.nix` , examples:

a. Call a test:

``` nix
lib.testing.callTest ./nixos/tests/simple.nix {};
```

b. Call a test for only x86_64-linux:

``` nix
lib.testing.callTest ./nixos/tests/simple.nix { systems = [ "x86_64-linux" ]; };
```

c. Call a test with custom parameters:

``` nix
lib.testing.callTest ./nixos/tests/nfs.nix { version = 3; };
```
#### nix-run-test

`nix-run-test`, a new utility to run nix tests has been added. It is just a wrapper around `nix-build` and `callTest` to run tests in an easy manner.

a. Call a test:

``` shell
$ nix-run-test ./nixos/tests/simple.nix
```

b. Prepare an interactive test:

``` shell
$ nix-run-test --interactive ./nixos/tests/simple.nix
```
### TODO
- Test in a Hydra
###### Things done
- [ ] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18142
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
