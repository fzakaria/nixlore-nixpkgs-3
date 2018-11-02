From: "screendriver" <screendriver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bat can't be installed
Date: Fri, 02 Nov 2018 11:35:04 +0000
Message-ID: <49642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49642
X-GitHub-Login: screendriver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

With the latest update of `bat` in pull request #48656 it is not possible to install that package on my machine. `cargo` tries to compile the package but fails with

```sh
     Running target/debug/deps/integration_tests-d8f306a54d249005

running 14 tests
test basic ... test basic has been running for over 60 seconds
test concatenate ... test concatenate has been running for over 60 seconds
test concatenate_stdin ... test concatenate_stdin has been running for over 60 seconds
test do_not_exit_directory ... test do_not_exit_directory has been running for over 60 seconds
test basic ... FAILED
test concatenate_stdin ... FAILED
test concatenate ... FAILED
test do_not_exit_directory ... FAILED
test fail_directory ... FAILED
test fail_non_existing ... FAILED
test line_numbers ... FAILED
test line_range_2_3 ... FAILED
test line_range_first_two ... FAILED
test line_range_last_3 ... FAILED
test pager_basic ... FAILED
test pager_disable ... FAILED
test pager_overwrite ... FAILED
test stdin ... FAILED

....

failures:
    basic
    concatenate
    concatenate_stdin
    do_not_exit_directory
    fail_directory
    fail_non_existing
    line_numbers
    line_range_2_3
    line_range_first_two
    line_range_last_3
    pager_basic
    pager_disable
    pager_overwrite
    stdin

test result: FAILED. 0 passed; 14 failed; 0 ignored; 0 measured; 0 filtered out

```

### Steps to reproduce

`nix-env -i bat`

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```sh
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.0.0, macOS 10.14`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(me): `"nixpkgs-19.03pre157646.f129ed25a04"`
 - nixpkgs: `/Users/me/.nix-defexpr/channels/nixpkgs`
```

Maybe @dywedir knows more because he created the pull request #48656?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49642
