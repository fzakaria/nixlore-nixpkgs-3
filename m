From: "mythmon" <mythmon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rustup can't find crate "std"
Date: Wed, 17 May 2017 18:06:20 +0000
Message-ID: <25863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25863
X-GitHub-Login: mythmon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After installing rust via rustup (installed via nix-shell or nix-env), trying to build even a simple hello world rust program results in `error[E0463]: can't find crate for 'std'`

I performed these tests on nixpkgs commit 6d599b791ec5d04504b90743447c23d3d23e10fc, which is the latest commit as I am writing this.

### Steps to reproduce

```
[mythmon@gallium:~]$ nix-shell --pure -p rustup
[nix-shell:~]$ BASE=/tmp/rustup-test-$$
[nix-shell:~]$ export RUSTUP_HOME=$BASE
[nix-shell:~]$ export CARGO_HOME=$BASE
[nix-shell:~]$ mkdir $BASE
[nix-shell:~]$ cd $BASE
[nix-shell:/tmp/rustup-test-9987]$ rustup toolchain list
[nix-shell:/tmp/rustup-test-9987]$ rustup toolchain install stable
info: syncing channel updates for 'stable-x86_64-unknown-linux-gnu'
info: downloading component 'rustc'
info: downloading component 'rust-std'
info: downloading component 'cargo'
info: downloading component 'rust-docs'
info: installing component 'rustc'
info: installing component 'rust-std'
info: installing component 'cargo'
info: installing component 'rust-docs'

  stable-x86_64-unknown-linux-gnu installed - rustc 1.17.0 (56124baa9 2017-04-24)
[nix-shell:/tmp/rustup-test-9987/test_project]$ rustup toolchain list
stable-x86_64-unknown-linux-gnu (default)
[nix-shell:/tmp/rustup-test-9987]$ rustup default stable
info: using existing install for 'stable-x86_64-unknown-linux-gnu'
info: default toolchain set to 'stable-x86_64-unknown-linux-gnu'

  stable-x86_64-unknown-linux-gnu unchanged - rustc 1.17.0 (56124baa9 2017-04-24)
[nix-shell:/tmp/rustup-test-9987]$ cargo new --bin test_project
     Created binary (application) `test_project` project
[nix-shell:/tmp/rustup-test-9987]$ cd test_project
[nix-shell:/tmp/rustup-test-9987/test_project]$ cargo run
   Compiling test_project v0.1.0 (file:///tmp/rustup-test-9987/test_project)
error[E0463]: can't find crate for `std`

error: aborting due to previous error

error: Could not compile `test_project`.

To learn more, run the command again with --verbose.
```


## Technical details

* System: 17.09pre106916.c5badb123a (Hummingbird)
* Nix version: nix-env (Nix) 1.11.9
* Nixpkgs version: "17.09pre106916.c5badb123a"
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25863
