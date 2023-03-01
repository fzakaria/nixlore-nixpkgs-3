From: "kotatsuyaki" <kotatsuyaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage: found duplicate version of package
Date: Wed, 01 Mar 2023 13:38:54 +0000
Message-ID: <30742.c1450168341@nixpkgs.nixlore.dev>
In-Reply-To: <30742@nixpkgs.nixlore.dev>
References: <30742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30742#issuecomment-1450168341
X-GitHub-Login: kotatsuyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this issue when trying to [wgsl-analyzer](https://github.com/wgsl-analyzer/wgsl-analyzer/blob/v0.6.2/crates/ide/Cargo.toml#L30). In their `ide` package, [they use multiple versions of the `naga` library](https://github.com/wgsl-analyzer/wgsl-analyzer/blob/e3175e599580b67175ab4d51dd2086466d18ebc7/crates/ide/Cargo.toml#L30) on purpose. Working around the issue seems to require patching a substantial amount of Rust code (to drop support for all versions of `naga` except for one), which is not sustainable and results in lost of functionality.

With the cancellation of rust-lang/cargo#10344 due to potential syntactic conflict with another Rust RFC, the problem is unlikely to be solved upstream soon. I support @kvtb's idea of migrating away from `cargo vendor` for `buildRustPackage`.
