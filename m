From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: fastmod
Date: Fri, 25 Dec 2026 10:16:04 +0000
Message-ID: <607171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607171
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

`nix build github:NixOS/nixpkgs/9a1fb54ce7fc506cbc9e15ab64c122bc09354849#fastmod`

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

https://hydra.nixos.org/build/358202416

### Relevant log output

```console
fastmod> failures:
fastmod> ---- tests::test_fixed_strings stdout ----
fastmod> thread 'tests::test_fixed_strings' (1545) panicked at src/main.rs:1011:14:
fastmod> called `Result::unwrap()` on an `Err` value: CargoError { cause: Some(NotFoundError { path: "/build/source/target/x86_64-unknown-linux-gnu/release/build/fastmod/da3a39284ed84a3e/out/fastmod" }) }
fastmod> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
fastmod> ---- tests::test_replace_next_to_unicode_character stdout ----
fastmod> thread 'tests::test_replace_next_to_unicode_character' (1550) panicked at src/main.rs:1165:14:
fastmod> called `Result::unwrap()` on an `Err` value: CargoError { cause: Some(NotFoundError { path: "/build/source/target/x86_64-unknown-linux-gnu/release/build/fastmod/da3a39284ed84a3e/out/fastmod" }) }
fastmod> ---- tests::test_empty_contents stdout ----
fastmod> thread 'tests::test_empty_contents' (1544) panicked at src/main.rs:1121:14:
fastmod> called `Result::unwrap()` on an `Err` value: CargoError { cause: Some(NotFoundError { path: "/build/source/target/x86_64-unknown-linux-gnu/release/build/fastmod/da3a39284ed84a3e/out/fastmod" }) }
fastmod> ---- tests::test_dollar_sign_in_replacement_string_with_fixed_strings stdout ----
fastmod> thread 'tests::test_dollar_sign_in_replacement_string_with_fixed_strings' (1543) panicked at src/main.rs:1182:14:
fastmod> called `Result::unwrap()` on an `Err` value: CargoError { cause: Some(NotFoundError { path: "/build/source/target/x86_64-unknown-linux-gnu/release/build/fastmod/da3a39284ed84a3e/out/fastmod" }) }
fastmod> ---- tests::test_simple_replace_all stdout ----
fastmod> thread 'tests::test_simple_replace_all' (1554) panicked at src/main.rs:959:14:
fastmod> called `Result::unwrap()` on an `Err` value: CargoError { cause: Some(NotFoundError { path: "/build/source/target/x86_64-unknown-linux-gnu/release/build/fastmod/da3a39284ed84a3e/out/fastmod" }) }
fastmod> ---- tests::test_hidden_files stdout ----
fastmod> thread 'tests::test_hidden_files' (1547) panicked at src/main.rs:1146:18:
fastmod> called `Result::unwrap()` on an `Err` value: CargoError { cause: Some(NotFoundError { path: "/build/source/target/x86_64-unknown-linux-gnu/release/build/fastmod/da3a39284ed84a3e/out/fastmod" }) }
fastmod> ---- tests::test_glob_matches stdout ----
fastmod> thread 'tests::test_glob_matches' (1546) panicked at src/main.rs:982:14:
fastmod> called `Result::unwrap()` on an `Err` value: CargoError { cause: Some(NotFoundError { path: "/build/source/target/x86_64-unknown-linux-gnu/release/build/fastmod/da3a39284ed84a3e/out/fastmod" }) }
fastmod> ---- tests::test_print_changed_files stdout ----
fastmod> thread 'tests::test_print_changed_files' (1549) panicked at src/main.rs:1068:14:
fastmod> called `Result::unwrap()` on an `Err` value: CargoError { cause: Some(NotFoundError { path: "/build/source/target/x86_64-unknown-linux-gnu/release/build/fastmod/da3a39284ed84a3e/out/fastmod" }) }
fastmod> failures:
fastmod>     tests::test_dollar_sign_in_replacement_string_with_fixed_strings
fastmod>     tests::test_empty_contents
fastmod>     tests::test_fixed_strings
fastmod>     tests::test_glob_matches
fastmod>     tests::test_hidden_files
fastmod>     tests::test_print_changed_files
fastmod>     tests::test_replace_next_to_unicode_character
fastmod>     tests::test_simple_replace_all
fastmod> test result: FAILED. 6 passed; 8 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.07s
fastmod> error: test failed, to rerun pass `--bin fastmod`
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.6-zen1, NixOS, 27.05 (Axolotl), 27.05.20261216.23bf328-patched`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.96.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: signed-caches, gc
System configuration file: /etc/nix/nix.conf
User configuration files: /home/gep/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/gep/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/gep/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/gep/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/gep/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/yyrzpgvczg1bsp220bl69pn909cgbw91-lix-2.96.0/share`
 - nixpkgs: `/nix/store/0zyc5l1yh89ywnz4xvy5r28rj5k8ykd6-nixpkgs-20261216.23bf328-patched`



### Notify maintainers

@jduan 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/607171
