From: "ilyagr" <ilyagr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nix-du
Date: Sat, 26 Dec 2026 02:37:00 +0000
Message-ID: <607475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607475
X-GitHub-Login: ilyagr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

nix build github:NixOS/nixpkgs/c6886d43ba48ee635b6fdd0959ce725b4d72efd2#nix-du

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/358266450

### Relevant log output

```console
WARNING: could not find /nix/var/nix/builds/nix-67851-493995469/source/target/aarch64-apple-darwin/release/build/nix-du/1d55a2258759ac13/out/nix-du, will search PATH
thread 'simple' (16857218) panicked at /nix/var/nix/builds/nix-67851-493995469/nix-du-1.2.4-vendor/source-registry-0/cli_test_dir-0.1.8/src/lib.rs:569:25:
error running command: Os { code: 2, kind: NotFound, message: "No such file or directory" }
test result: FAILED. 0 passed; 15 failed; 0 ignored; 0 measured; 0 filtered out; finished in 30.21s
```

### Additional context

Fails on both [linux](https://hydra.nixos.org/build/358266452) and Macs (hydra link above).

The problem is only in tests, with `doCheck = false` AI (Claude Opus 5.6) could build it fine.

AI believes the issue is `cli_test_dir`, a dependency of `nix-du`'s tests, not working with Rust 1.100. https://github.com/emk/subtitles-rs/issues/65

Fixes to similar issues (again suggested by AI): https://github.com/NixOS/nixpkgs/pull/607359 by @mdaniels5757, or https://github.com/NixOS/nixpkgs/pull/606973 that simply removes the tests.


### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 27.2.0, macOS 27.2.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.36.1`
 - nixpkgs: `/nix/store/pha443h90acp9ffp9qcgy62rn7irffjr-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/607475
