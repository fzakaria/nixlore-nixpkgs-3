From: "libewa" <libewa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nix-du
Date: Sun, 27 Dec 2026 21:07:14 +0000
Message-ID: <608218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608218
X-GitHub-Login: libewa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

nix build nixpkgs/nixos-unstable#nix-du

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/358603024

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/xscgbycjbd96xj22zk4pi3izq76jvsmd-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/nix-du-1.2.4-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargoBuildHook
cargoBuildHook flags: -j 12 --target x86_64-unknown-linux-gnu --offline --profile release
   Compiling autocfg v1.5.0
…
   Compiling dashmap v6.1.0
   Compiling nix-du v1.2.4 (/build/source)
   Compiling scarlet v1.2.0
    Finished `release` profile [optimized + debuginfo] target(s) in 37.10s
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
buildPhase completed in 38 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
Executing cargoCheckHook
cargoCheckHook flags: -j 12 --profile release --target x86_64-unknown-linux-gnu --offline --
   Compiling libm v0.2.16
…
   Compiling nix-du v1.2.4 (/build/source)
warning: unused import: `crate::depgraph::*`
   --> src/reduction.rs:383:9
    |
383 |     use crate::depgraph::*;
    |         ^^^^^^^^^^^^^^^^^^
    |
    = note: `#[warn(unused_imports)]` (part of `#[warn(unused)]`) on by default

warning: `nix-du` (bin "nix-du" test) generated 1 warning (run `cargo fix --bin "nix-du" -p nix-du --tests` to apply 1 suggestion)
    Finished `release` profile [optimized + debuginfo] target(s) in 29.44s
     Running unittests src/main.rs (target/x86_64-unknown-linux-gnu/release/build/nix-du/fc63e45a6e8809d3/out/nix_du-fc63e45a6e8809d3)

running 8 tests
test reduction::test_hash ... ok
test reduction::tests::check_merge_transient_roots ... ok
test reduction::tests::check_keep ... ok
test reduction::tests::check_condense ... ok
test reduction::tests::check_keep_reachable ... ok
test reduction::test_hash_larger ... ok
test reduction::tests::check_transitive_reduction ... ok
test reduction::tests::invariants ... ok

test result: ok. 8 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.12s

     Running tests/common.rs (target/x86_64-unknown-linux-gnu/release/build/nix-du/97ff5ee4b6dc1847/out/common-97ff5ee4b6dc1847)

running 15 tests
WARNING: could not find /build/source/target/x86_64-unknown-linux-gnu/release/build/nix-du/97ff5ee4b6dc1847/out/nix-du, will search PATH
…
test autodetect_un_optimised ... FAILED
test k2_1 ... FAILED
test filter_number_root_kept ... FAILED
test filter_size_root_kept ... FAILED
test rooted_lazy ... FAILED
test filter_number_non_root ... FAILED
test filter_number_root_not_kept ... FAILED
test filter_size_root_not_kept ... FAILED
test optimise ... FAILED
test simple ... FAILED
test rooted_simple ... FAILED
test filter_size_non_root ... FAILED
…
failures:
    autodetect_optimised
    autodetect_un_optimised
    filter_number_non_root
    filter_number_root_kept
    filter_number_root_not_kept
    filter_size_non_root
    filter_size_root_kept
    filter_size_root_not_kept
    k2_1
    keep_both
    keep_outputs
    optimise
    rooted_lazy
    rooted_simple
    simple

test result: FAILED. 0 passed; 15 failed; 0 ignored; 0 measured; 0 filtered out; finished in 4.21s

error: test failed, to rerun pass `--test common`
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.9, NixOS, 27.05 (Axolotl), 27.05.20261216.23bf328`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.4
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux, i686-windows, riscv64-linux, x86_64-windows
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/linus/.config/nix/nix.conf:/nix/store/jfrz1bbafdwfylgg83brxqwxiyjrn4h8-stylix-kde-config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/linus/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/linus/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/linus/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/4vlpgf4mjhy2jgm9fpw0pjx513glcvvi-lix-2.95.4/share`
 - nixpkgs: `/nix/store/5q9z4gxizaxcifgzyvg7nzccqi2chxm5-source`

### Notify maintainers

@symphorien 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/608218
