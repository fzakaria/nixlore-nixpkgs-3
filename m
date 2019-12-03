From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-edit: 0.3.3 -> 0.4.0
Date: Tue, 03 Dec 2019 23:52:23 +0000
Message-ID: <70917.c561410316@nixpkgs.nixlore.dev>
In-Reply-To: <70917@nixpkgs.nixlore.dev>
References: <70917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70917#issuecomment-561410316
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All tests pass under `nix-shell` running `cargo test` without dependency vendoring. If I vendor the dependencies manually before running `cargo test`, I get the following error:

```
failures:

---- upgrade_to_lockfile stdout ----
Status code: ExitStatus(ExitStatus(256))
STDOUT: 
STDERR: Command failed due to unhandled error: Invalid manifest

Caused by: Error during execution of `cargo metadata`: error: failed to select a version for the requirement `rand = "= 0.3.10"`
  candidate versions found which didn't match: 0.7.2, 0.6.5, 0.4.6
  location searched: directory source `/tmp/nix/cargo-edit/source/vendor` (which is replacing registry `https://github.com/rust-lang/c
rates.io-index`)                                                                                                                     
required by package `one v0.1.0 (/run/user/1000/cargo-edit-test.CN8wwS6TWgym)`
perhaps a crate was updated and forgotten to be re-vendored?


thread 'upgrade_to_lockfile' panicked at 'cargo-upgrade failed to execute', tests/utils.rs:75:9
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace.

---- upgrade_workspace_to_lockfile stdout ----
Status code: ExitStatus(ExitStatus(256))
STDOUT: 
STDERR: Command failed due to unhandled error: Invalid manifest

Caused by: Error during execution of `cargo metadata`:     Blocking waiting for file lock on package cache
error: failed to select a version for the requirement `libc = "= 0.2.62"`
  candidate versions found which didn't match: 0.2.65
  location searched: directory source `/tmp/nix/cargo-edit/source/vendor` (which is replacing registry `https://github.com/rust-lang/c
rates.io-index`)                                                                                                                     
required by package `one v0.1.0 (/run/user/1000/upgrade_workspace.DcB2AlB5J7Gc/one)`
perhaps a crate was updated and forgotten to be re-vendored?


thread 'upgrade_workspace_to_lockfile' panicked at 'cargo-upgrade failed to execute', tests/utils.rs:75:9


failures:
    upgrade_to_lockfile
    upgrade_workspace_to_lockfile
```

It's different to the error given by `nix-build`, but maybe it's related?
