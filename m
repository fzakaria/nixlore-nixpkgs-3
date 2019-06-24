From: "nmattia" <nmattia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildRustPackage uses different compilation options for tests
Date: Mon, 24 Jun 2019 12:50:05 +0000
Message-ID: <63730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63730
X-GitHub-Login: nmattia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

https://github.com/NixOS/nixpkgs/blob/57b1f5386289dbe4be14ac8960687c12334d6dfb/pkgs/build-support/rust/default.nix#L105-L106

https://github.com/NixOS/nixpkgs/blob/57b1f5386289dbe4be14ac8960687c12334d6dfb/pkgs/build-support/rust/default.nix#L124

By defaul buildRustPackage runs
 * cargo build --release
 * cargo test
Which means that
 1. All libraries must be recompiled for the tests to run
 2. The code being tested has different compilation options

It'd be nicer to use `cargo test --${buildType}`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63730
