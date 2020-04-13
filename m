From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptags: init at 0.3.2
Date: Mon, 13 Apr 2020 00:31:28 +0000
Message-ID: <85112.c612699255@nixpkgs.nixlore.dev>
In-Reply-To: <85112@nixpkgs.nixlore.dev>
References: <85112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85112#issuecomment-612699255
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Why `[WIP]`?

This is the first time I try to bundle a Rust package for nix...
And I would accept a bit of help as I encountered <strike>2</strike> 1 problem with this expression:

#### Custom `--target` flags

[ptags uses different `--target` flags](https://github.com/dalance/ptags/blob/master/Makefile#L23-L33) depending on the targeted platform, but `buildRustPackage` have default ones, resulting in the build failing because of the duplicate flag.

<strike>
#### Failing tests

The tests are failing, and I could not figure out why...

  See the error details
```
running 18 tests
test bin::tests::test_run_config ... ok
test bin::tests::test_run_completion ... ok
test bin::tests::test_run_fail ... ok
test bin::tests::test_run ... FAILED
test cmd_ctags::tests::test_call_exclude ... FAILED
test bin::tests::test_run_opt ... FAILED
test cmd_ctags::tests::test_call ... FAILED
test cmd_ctags::tests::test_ctags_fail ... FAILED
test cmd_ctags::tests::test_call_with_opt ... FAILED
test cmd_ctags::tests::test_get_tags_header ... FAILED
test cmd_git::tests::test_command_fail ... ok
test cmd_ctags::tests::test_command_fail ... FAILED
test cmd_git::tests::test_get_files ... FAILED
test cmd_git::tests::test_get_files_exclude_lfs_cd ... FAILED
test cmd_git::tests::test_get_files_exclude_lfs ... FAILED
test cmd_git::tests::test_get_files_include_submodule ... FAILED
test cmd_git::tests::test_git_fail ... ok
test cmd_git::tests::test_get_files_include_untracked ... FAILED

failures:

---- bin::tests::test_run stdout ----
thread 'bin::tests::test_run' panicked at 'assertion failed: ret.is_ok()', src/bin.rs:323:9
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- cmd_ctags::tests::test_call_exclude stdout ----
Call : cd .; git ls-files --cached --exclude-standard
thread 'cmd_ctags::tests::test_call_exclude' panicked at 'called `Result::unwrap()` on an `Err` value: ErrorMessage { msg: ExecFailed { cmd: "cd .; git ls-files --cached --exclude-standard", err: "fatal: not a git repository (or any of the parent directories): .git\n" } }', src/cmd_ctags.rs:232:21

---- bin::tests::test_run_opt stdout ----
Call : cd .; git ls-files --cached --exclude-standard
thread 'bin::tests::test_run_opt' panicked at 'assertion failed: ret.is_ok()', src/bin.rs:331:9

---- cmd_ctags::tests::test_call stdout ----
thread 'cmd_ctags::tests::test_call' panicked at 'called `Result::unwrap()` on an `Err` value: ErrorMessage { msg: ExecFailed { cmd: "cd .; git ls-files --cached --exclude-standard", err: "fatal: not a git repository (or any of the parent directories): .git\n" } }', src/cmd_ctags.rs:199:21

---- cmd_ctags::tests::test_ctags_fail stdout ----
thread 'cmd_ctags::tests::test_ctags_fail' panicked at 'called `Result::unwrap()` on an `Err` value: ErrorMessage { msg: ExecFailed { cmd: "cd .; git ls-files --cached --exclude-standard", err: "fatal: not a git repository (or any of the parent directories): .git\n" } }', src/cmd_ctags.rs:264:21

---- cmd_ctags::tests::test_call_with_opt stdout ----
thread 'cmd_ctags::tests::test_call_with_opt' panicked at 'called `Result::unwrap()` on an `Err` value: ErrorMessage { msg: ExecFailed { cmd: "cd .; git ls-files --cached --exclude-standard", err: "fatal: not a git repository (or any of the parent directories): .git\n" } }', src/cmd_ctags.rs:212:21

---- cmd_ctags::tests::test_get_tags_header stdout ----
thread 'cmd_ctags::tests::test_get_tags_header' panicked at 'called `Result::unwrap()` on an `Err` value: Os { code: 2, kind: NotFound, message: "No such file or directory" }', src/cmd_ctags.rs:276:22

---- cmd_ctags::tests::test_command_fail stdout ----
thread 'cmd_ctags::tests::test_command_fail' panicked at 'called `Result::unwrap()` on an `Err` value: ErrorMessage { msg: ExecFailed { cmd: "cd .; git ls-files --cached --exclude-standard", err: "fatal: not a git repository (or any of the parent directories): .git\n" } }', src/cmd_ctags.rs:252:21

---- cmd_git::tests::test_get_files stdout ----
thread 'cmd_git::tests::test_get_files' panicked at 'called `Result::unwrap()` on an `Err` value: ErrorMessage { msg: ExecFailed { cmd: "cd .; git ls-files --cached --exclude-standard", err: "fatal: not a git repository (or any of the parent directories): .git\n" } }', src/cmd_git.rs:207:21

---- cmd_git::tests::test_get_files_exclude_lfs_cd stdout ----
thread 'cmd_git::tests::test_get_files_exclude_lfs_cd' panicked at 'called `Result::unwrap()` on an `Err` value: ErrorMessage { msg: ExecFailed { cmd: "cd src; git ls-files --cached --exclude-standard", err: "fatal: not a git repository (or any of the parent directories): .git\n" } }', src/cmd_git.rs:229:21

---- cmd_git::tests::test_get_files_exclude_lfs stdout ----
thread 'cmd_git::tests::test_get_files_exclude_lfs' panicked at 'called `Result::unwrap()` on an `Err` value: ErrorMessage { msg: ExecFailed { cmd: "cd .; git ls-files --cached --exclude-standard", err: "fatal: not a git repository (or any of the parent directories): .git\n" } }', src/cmd_git.rs:215:21

---- cmd_git::tests::test_get_files_include_submodule stdout ----
thread 'cmd_git::tests::test_get_files_include_submodule' panicked at 'called `Result::unwrap()` on an `Err` value: ErrorMessage { msg: ExecFailed { cmd: "cd .; git ls-files --cached --exclude-standard --recurse-submodules", err: "fatal: not a git repository (or any of the parent directories): .git\n" } }', src/cmd_git.rs:240:21

---- cmd_git::tests::test_get_files_include_untracked stdout ----
thread 'cmd_git::tests::test_get_files_include_untracked' panicked at 'called `Result::unwrap()` on an `Err` value: ErrorMessage { msg: ExecFailed { cmd: "cd .; git ls-files --cached --exclude-standard --other", err: "fatal: not a git repository (or any of the parent directories): .git\n" } }', src/cmd_git.rs:259:21


failures:
    bin::tests::test_run
    bin::tests::test_run_opt
    cmd_ctags::tests::test_call
    cmd_ctags::tests::test_call_exclude
    cmd_ctags::tests::test_call_with_opt
    cmd_ctags::tests::test_command_fail
    cmd_ctags::tests::test_ctags_fail
    cmd_ctags::tests::test_get_tags_header
    cmd_git::tests::test_get_files
    cmd_git::tests::test_get_files_exclude_lfs
    cmd_git::tests::test_get_files_exclude_lfs_cd
    cmd_git::tests::test_get_files_include_submodule
    cmd_git::tests::test_get_files_include_untracked

test result: FAILED. 5 passed; 13 failed; 0 ignored; 0 measured; 0 filtered out
```
</strike>

Thank you :)
