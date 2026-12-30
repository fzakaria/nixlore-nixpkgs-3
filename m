From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: lon
Date: Wed, 30 Dec 2026 23:11:54 +0000
Message-ID: <609606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/609606
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Steps to reproduce

Attempt to build a `nix-darwin` config that contains `lon` in `environment.systemPackages` or within a `nix-shell` environment

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/356722293

### Relevant log output
```console
Running tests/integration/main.rs (target/aarch64-apple-darwin/release/deps/integration-74e9ea8fb9d757f5)

running 5 tests
test ignored::add::add_ssh ... ignored
test init::create_files ... ok
test remove::remove ... ok
test update::update_local ... FAILED
test add::add_local ... FAILED

failures:

---- update::update_local stdout ----
Writing lon.nix...
Writing empty lon.lock...
Adding repo...
Locked revision: 1110e91bd28c6dc11337bbe126d6e0f4e3302e8b
Failed to compute hash for /nix/var/nix/b/72hwpl9pm6lsp46jqmmd1j1xs0/.tmpqdcbYt@1110e91bd28c6dc11337bbe126d6e0f4e3302e8b: Failed to prefetch git from /nix/var/nix/b/72hwpl9pm6lsp46jqmmd1j1xs0/.tmpqdcbYt@1110e91bd28c6dc11337bbe126d6e0f4e3302e8b
Initialized empty Git repository in /nix/var/nix/b/72hwpl9pm6lsp46jqmmd1j1xs0/git-checkout-tmp-Y7CicyZY/clone/.git/
From /nix/var/nix/b/72hwpl9pm6lsp46jqmmd1j1xs0/.tmpqdcbYt
 * branch            HEAD       -> FETCH_HEAD
Switched to a new branch 'fetchgit'
removing `.git'...
error: cannot open connection to remote store 'daemon': error: Nix daemon disconnected unexpectedly (maybe it crashed?)
maybe try again with `nix-prefetch-git --no-add-path <...>' ?


thread 'update::update_local' (86757) panicked at tests/integration/update.rs:25:5:
Failed to add repo
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- add::add_local stdout ----
Writing lon.nix...
Writing empty lon.lock...
Adding repo...
Locked revision: 1110e91bd28c6dc11337bbe126d6e0f4e3302e8b
Failed to compute hash for /nix/var/nix/b/72hwpl9pm6lsp46jqmmd1j1xs0/.tmpOhzN5D@1110e91bd28c6dc11337bbe126d6e0f4e3302e8b: Failed to prefetch git from /nix/var/nix/b/72hwpl9pm6lsp46jqmmd1j1xs0/.tmpOhzN5D@1110e91bd28c6dc11337bbe126d6e0f4e3302e8b
Initialized empty Git repository in /nix/var/nix/b/72hwpl9pm6lsp46jqmmd1j1xs0/git-checkout-tmp-8SRr6Akr/clone/.git/
From /nix/var/nix/b/72hwpl9pm6lsp46jqmmd1j1xs0/.tmpOhzN5D
 * branch            HEAD       -> FETCH_HEAD
Switched to a new branch 'fetchgit'
removing `.git'...
error: cannot open connection to remote store 'daemon': error: Nix daemon disconnected unexpectedly (maybe it crashed?)
maybe try again with `nix-prefetch-git --no-add-path <...>' ?


thread 'add::add_local' (86754) panicked at tests/integration/add.rs:25:5:
Failed to add repo


failures:
    add::add_local
    update::update_local

test result: FAILED. 2 passed; 2 failed; 1 ignored; 0 measured; 0 filtered out; finished in 3.94s

error: test failed, to rerun pass `--test integration`
error: builder for '/nix/store/kkcq88hbr9xjcqwk3z6p22fb9iyys2in-lon-1.0.0.drv' failed with exit code 101;
       last 25 log lines:
       > Writing lon.nix...
       > Writing empty lon.lock...
       > Adding repo...
       > Locked revision: 1110e91bd28c6dc11337bbe126d6e0f4e3302e8b
       > Failed to compute hash for /nix/var/nix/b/72hwpl9pm6lsp46jqmmd1j1xs0/.tmpOhzN5D@1110e91bd28c6dc11337bbe126d6e0f4e3302e8b: Failed to prefetch git from /nix/var/nix/b/72hwpl9pm6lsp46jqmmd1j1xs0/.tmpOhzN5D@1110e91bd28c6dc11337bbe126d6e0f4e3302e8b
       > Initialized empty Git repository in /nix/var/nix/b/72hwpl9pm6lsp46jqmmd1j1xs0/git-checkout-tmp-8SRr6Akr/clone/.git/
       > From /nix/var/nix/b/72hwpl9pm6lsp46jqmmd1j1xs0/.tmpOhzN5D
       >  * branch            HEAD       -> FETCH_HEAD
       > Switched to a new branch 'fetchgit'
       > removing `.git'...
       > error: cannot open connection to remote store 'daemon': error: Nix daemon disconnected unexpectedly (maybe it crashed?)
       > maybe try again with `nix-prefetch-git --no-add-path <...>' ?
       >
       >
       > thread 'add::add_local' (86754) panicked at tests/integration/add.rs:25:5:
       > Failed to add repo
       >
       >
       > failures:
       >     add::add_local
       >     update::update_local
       >
       > test result: FAILED. 2 passed; 2 failed; 1 ignored; 0 measured; 0 filtered out; finished in 3.94s
       >
       > error: test failed, to rerun pass `--test integration`
       For full logs, run:
        nix-store -l /nix/store/kkcq88hbr9xjcqwk3z6p22fb9iyys2in-lon-1.0.0.drv
error: 1 dependencies of derivation '/nix/store/bvbj61sk2apg28a5s1w7pjyim9ya8046-system-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hj3bv2k4frahdsn78b30hpiig15jzppj-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/49bab5mm8rjynxwik9x8ajgl89k7wcix-etc.drv' failed to build
error: 2 dependencies of derivation '/nix/store/1q72mzvlbxpm2v2q1k5xnwk643dpivnv-darwin-system-26.11.drv' failed to build
```
### Additional context

_No response_

### System metadata
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 27.3.0, macOS 27.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.95.4
System type: aarch64-darwin
Additional system types: 
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/evelynchance/.config/nix/nix.conf:/Users/evelynchance/.nix-profile/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/2i7r05v4xypc3g031yzm1xghq140095m-lix-2.95.4/share`
 - channels(root): `"darwin-26.11.tar.gz, nixpkgs-26.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
 ```
### Notify maintainers

@Ma27 @nikstur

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
GitHub: https://github.com/NixOS/nixpkgs/issues/609606
