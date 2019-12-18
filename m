From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tree-sitter out of date
Date: Wed, 18 Dec 2019 11:40:37 +0000
Message-ID: <75863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75863
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
 tree-sitter on nixos-unstable doesn't build.
So I tried bumping the package but ended up with another issue:

```
---- tests::highlight_test::test_highlighting_ejs stdout ----
thread 'tests::highlight_test::test_highlighting_ejs' panicked at 'called `Result::unwrap()` on an `Err` value: Error(["/build/source/target/scratch/html.so: invalid ELF header", "Error opening dynamic library \"/build/source/target/scratch/html.so\""])', src/libcore/result.rs:1165:5
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace.

```
May need a patchelf ?

**To Reproduce**
nix build tree-sitter -f channel:nixos-unstable

**Expected behavior**
A clear and concise description of what you expected to happen.


**Metadata**
```
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.84, NixOS, 20.03.git.2bb799f (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(teto): `"nixos-18.09.tar.gz-18.09"`
 - channels(root): `""`
 - nixpkgs: `/home/teto/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: tree-sitter
# a list of nixos modules affected by the problem
module:
```
CC @Profpatsch as per  https://github.com/NixOS/nixpkgs/pull/66758

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75863
