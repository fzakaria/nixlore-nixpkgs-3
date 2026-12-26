From: "pablodz" <pablodz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sentry-cli
Date: Sat, 26 Dec 2026 23:39:59 +0000
Message-ID: <607813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607813
X-GitHub-Login: pablodz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226233959.lr0kQt5cjNBKzwfSnd-Z74hHEl-i65qX0-k53yrlurI@z>

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

1. Run:
   ```sh
   nix --extra-experimental-features 'nix-command flakes' build --no-link 'github:NixOS/nixpkgs/c6886d43ba48ee635b6fdd0959ce725b4d72efd2#sentry-cli'
   ```
2. Observe `checkPhase` failing with 16 failed integration tests (`integration::sourcemaps::inject::*` and `integration::sourcemaps::upload::*`).

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/358362676/log/tail

### Relevant log output

```console
Testing tests/integration/_cases/sourcemaps/sourcemaps-inject-bundlers.trycmd:2 ... ignored
Testing tests/integration/_cases/sourcemaps/sourcemaps-upload-modern.trycmd:2 ... ignored
...
---- integration::sourcemaps::inject::command_sourcemaps_inject_output stdout ----

thread 'integration::sourcemaps::inject::command_sourcemaps_inject_output' (7767) panicked at tests/integration/sourcemaps/inject.rs:288:9:
assertion `left == right` failed: the contents of tests/integration/_cases/sourcemaps/sourcemaps-inject.in/server/app/page.js and tests/integration/_expected_outputs/sourcemaps/sourcemaps-inject/server/app/page.js differ
  left: "//# sourceMappingURL=page.js.map"
 right: "!function(){try{var e=\"undefined\"!=typeof window?window:\"undefined\"!=typeof global?global:\"undefined\"!=typeof globalThis?globalThis:\"undefined\"!=typeof self?self:{},n=(new e.Error).stack;n&&(e._sentryDebugIds=e._sentryDebugIds||{},e._sentryDebugIds[n]=\"a07e27cd-f8b3-580d-ae91-62bca0119d04\")}catch(e){}}();\n//# sourceMappingURL=page.js.map\n//# debugId=a07e27cd-f8b3-580d-ae91-62bca0119d04\n"

---- integration::sourcemaps::upload::command_sourcemaps_upload_some_debugids stdout ----

thread 'integration::sourcemaps::upload::command_sourcemaps_upload_some_debugids' (7797) panicked at tests/integration/test_utils/test_manager.rs:61:18:

> Expected 1 request(s) to:

GET /api/0/organizations/wat-org/chunk-upload/

...but received 0

failures:
    integration::sourcemaps::inject::command_sourcemaps_inject_bundlers
    integration::sourcemaps::inject::command_sourcemaps_inject_double_association
    integration::sourcemaps::inject::command_sourcemaps_inject_not_compiled
    integration::sourcemaps::inject::command_sourcemaps_inject_output
    integration::sourcemaps::inject::command_sourcemaps_inject_output_embedded
    integration::sourcemaps::inject::command_sourcemaps_inject_output_nomappings
    integration::sourcemaps::inject::command_sourcemaps_inject_output_split
    integration::sourcemaps::inject::command_sourcemaps_inject_output_split_ambiguous
    integration::sourcemaps::upload::command_sourcemaps_upload_debugid_alias
    integration::sourcemaps::upload::command_sourcemaps_upload_modern
    integration::sourcemaps::upload::command_sourcemaps_upload_modern_v2
    integration::sourcemaps::upload::command_sourcemaps_upload_no_dedupe
    integration::sourcemaps::upload::command_sourcemaps_upload_skip_already_uploaded
    integration::sourcemaps::upload::command_sourcemaps_upload_some_debugids
    integration::sourcemaps::upload::command_sourcemaps_upload_some_debugids_v2
    integration::sourcemaps::upload::command_sourcemaps_upload_successfully_upload_file

test result: FAILED. 157 passed; 16 failed; 0 ignored; 0 measured; 5 filtered out; finished in 1.06s
```

### Additional context

#### Root cause

During `checkPhase`, all `.trycmd` cases are marked as `... ignored`, so `sentry-cli` is never executed for those tests:

1. In `tests/integration/test_utils/test_manager.rs`, `TrycmdTestManager::new` creates `trycmd::TestCases::new()` without explicitly registering `sentry-cli` via `env!("CARGO_BIN_EXE_sentry-cli")`.
2. `trycmd` (`0.14.21`) delegates binary discovery to `snapbox` (`0.4.17`, `src/cmd.rs:1021-1031`), which infers `target_dir()` from `std::env::current_exe()` by popping the executable and checking `if path.ends_with("deps") { path.pop(); }`.
3. With `cargo 1.100.1` in `nixpkgs` (`c6886d43ba48ee635b6fdd0959ce725b4d72efd2`), that heuristic no longer locates the `sentry-cli` binary, leaving the step as an unresolved `Bin::Name("sentry-cli")`.
4. `trycmd` (`src/runner.rs:343-348`) silently treats any unresolved `Bin::Name` as `SpawnStatus::Skipped` (`... ignored`) and returns `Ok` without spawning the command.
5. As a result, the 8 `integration::sourcemaps::inject::*` tests fail comparing unmodified `.js` files against `_expected_outputs`, and the 8 `integration::sourcemaps::upload::*` tests fail with `Expected N request(s) ... but received 0`.

#### Suggested fix

Explicitly register the binary in `TrycmdTestManager::new` (`tests/integration/test_utils/test_manager.rs`):

```rust
test_case.register_bin("sentry-cli", env!("CARGO_BIN_EXE_sentry-cli"));
```

#### Hydra status

Latest Hydra `unstable` build for `sentry-cli.x86_64-linux` succeeds (`https://hydra.nixos.org/build/357155645`), but for a different derivation (`/nix/store/lmigpd7a2w57rdjibm45wihy8zmnvnzw-sentry-cli-2.58.2.drv` vs `/nix/store/n3gs2nlnccf52jg4lhczkpiymx1fl1cw-sentry-cli-2.58.2.drv`).

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 7.0.0-56-generic, Ubuntu, 26.04.1 LTS (Resolute Raccoon), nobuild`
- multi-user?: `no`
- sandbox: `yes`
- version: `nix-env (Nix) 2.35.2`
- nixpkgs: `not found`

### Notify maintainers

@rizary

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
GitHub: https://github.com/NixOS/nixpkgs/issues/607813
