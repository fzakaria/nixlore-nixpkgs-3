From: "SputerSnoot" <SputerSnoot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: but
Date: Tue, 22 Dec 2026 15:54:50 +0000
Message-ID: <606013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606013
X-GitHub-Login: SputerSnoot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

- run `NIXPKGS_ALLOW_UNFREE=1 nix build --impure --no-link github:NixOS/nixpkgs/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6#but`
- the build fails while compiling `aws-lc-sys-0.42.0` with `AWS_LC_SYS_USE_SYSTEM=1`
- adding `aws-lc` to `buildInputs` gets past that and then fails in `libgit2-sys` because `libgit2-experimental.pc` is missing.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
thread 'main' (1546) panicked at /build/but-0.22.3-vendor/source-registry-0/aws-lc-sys-0.42.0/builder/main.rs:692:9:
AWS_LC_SYS_USE_SYSTEM=1 requires a system-installed AWS-LC, but none was found.
Set AWS_LC_SYS_SYSTEM_DIR to point at an install, provide OPENSSL_DIR, or unset AWS_LC_SYS_USE_SYSTEM to build from source.
Re-run with `-vv` to see why each discovered candidate was rejected.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```

### Additional context

failed derivation: /nix/store/c5vqmd6dyqql2hafnham5lp2y929qxxj-but-0.22.3.drv

as i understand `cargoSetupHook`'s `cargoUseSystemLibs` (via `cargo-setup-hook.sh`) now exports `AWS_LC_SYS_USE_SYSTEM=1`, `LIBGIT2_NO_VENDOR=1`, `RUSTONIG_SYSTEM_LIBONIG=1`, etc. for rust builds. `but/package.nix` only has `openssl` and `dbus` in `buildInputs`, so it fails.

the `gitbutler` package from the same source already carries the needed system deps: `aws-lc`, `libgit2.override { withExperimentalSha256 = true; }`, `oniguruma`, `sqlite`.

the likely fix is adding those to `but`'s `buildInputs`
```
aws-lc
(libgit2.override { withExperimentalSha256 = true; })
oniguruma
sqlite
```

Assisted-by: OpenCode DeepSeek V4.1 Flash 1214

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.9, NixOS, 27.05 (Axolotl), 27.05.20261216.23bf328`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/5q9z4gxizaxcifgzyvg7nzccqi2chxm5-source`

### Notify maintainers

@Parry-97 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/606013
