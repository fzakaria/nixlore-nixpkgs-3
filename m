From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixes cargo-edit
Date: Thu, 31 May 2018 07:42:20 +0000
Message-ID: <39348.c393440118@nixpkgs.nixlore.dev>
In-Reply-To: <39348@nixpkgs.nixlore.dev>
References: <39348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39348#issuecomment-393440118
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39348&attempt_id=3c035761-e9cf-4b31-a26b-b7b856a4807c)

Attempted: cargo-edit

Partial log (click to expand)
```
Building cargo_rm (src/bin/rm/main.rs)
Running rustc --crate-name cargo_rm src/bin/rm/main.rs --crate-type bin -C opt-level=3 -C codegen-units=1 --cfg feature="default" --out-dir target/bin --emit=dep-info,link -L dependency=target/deps -l framework=CoreFoundation -l framework=Security --extern docopt=/nix/store/221ngg9d19ass7b8pqqwd671hwfdcjby-rust_docopt-0.8.1/lib/libdocopt-12b70277bd.rlib --extern pad=/nix/store/v7wdd0myc95ixg14x50f5l3y6dxv0gdk-rust_pad-0.1.4/lib/libpad-d0b9a032b1.rlib --extern quick_error=/nix/store/3mrsiyazkynxafp2vppyn03ac6r8xijl-rust_quick-error-1.2.0/lib/libquick_error-51269fa6f5.rlib --extern regex=/nix/store/24cvpjxb111a4j2lxvgi389x6mghvv68-rust_regex-0.2.2/lib/libregex-bfdb2fdb8b.rlib --extern reqwest=/nix/store/pmib8zdkb014k75fnq8kgi0pamfzqd72-rust_reqwest-0.7.1/lib/libreqwest-7e2274c82e.rlib --extern semver=/nix/store/p98wb5nhkzid0vqfjsc12h4v78xd3ys2-rust_semver-0.7.0/lib/libsemver-fc5239a5b9.rlib --extern serde=/nix/store/3d02alwpl5f93iij368clway95hlc079-rust_serde-1.0.10/lib/libserde-543e46ed03.rlib --extern serde_derive=/nix/store/x9s89rxv5ch03m7mk46p7d5cfvd422am-rust_serde_derive-1.0.10/lib/libserde_derive-81127ca55e.dylib --extern serde_json=/nix/store/hq1j5xz8x0sq3xn1dss1bnqrgmzn22nd-rust_serde_json-1.0.2/lib/libserde_json-044726b45c.rlib --extern toml=/nix/store/qqxc3687sqllvgwncfnrys60myy1g7f8-rust_toml-0.4.2/lib/libtoml-3c4badb035.rlib --extern cargo_edit=target/lib/libcargo_edit-f8705a971a.rlib --cap-lints allow -l framework=CoreFoundation -l framework=Security --color always
Building cargo_upgrade (src/bin/upgrade/main.rs)
Running rustc --crate-name cargo_upgrade src/bin/upgrade/main.rs --crate-type bin -C opt-level=3 -C codegen-units=1 --cfg feature="default" --out-dir target/bin --emit=dep-info,link -L dependency=target/deps -l framework=CoreFoundation -l framework=Security --extern docopt=/nix/store/221ngg9d19ass7b8pqqwd671hwfdcjby-rust_docopt-0.8.1/lib/libdocopt-12b70277bd.rlib --extern pad=/nix/store/v7wdd0myc95ixg14x50f5l3y6dxv0gdk-rust_pad-0.1.4/lib/libpad-d0b9a032b1.rlib --extern quick_error=/nix/store/3mrsiyazkynxafp2vppyn03ac6r8xijl-rust_quick-error-1.2.0/lib/libquick_error-51269fa6f5.rlib --extern regex=/nix/store/24cvpjxb111a4j2lxvgi389x6mghvv68-rust_regex-0.2.2/lib/libregex-bfdb2fdb8b.rlib --extern reqwest=/nix/store/pmib8zdkb014k75fnq8kgi0pamfzqd72-rust_reqwest-0.7.1/lib/libreqwest-7e2274c82e.rlib --extern semver=/nix/store/p98wb5nhkzid0vqfjsc12h4v78xd3ys2-rust_semver-0.7.0/lib/libsemver-fc5239a5b9.rlib --extern serde=/nix/store/3d02alwpl5f93iij368clway95hlc079-rust_serde-1.0.10/lib/libserde-543e46ed03.rlib --extern serde_derive=/nix/store/x9s89rxv5ch03m7mk46p7d5cfvd422am-rust_serde_derive-1.0.10/lib/libserde_derive-81127ca55e.dylib --extern serde_json=/nix/store/hq1j5xz8x0sq3xn1dss1bnqrgmzn22nd-rust_serde_json-1.0.2/lib/libserde_json-044726b45c.rlib --extern toml=/nix/store/qqxc3687sqllvgwncfnrys60myy1g7f8-rust_toml-0.4.2/lib/libtoml-3c4badb035.rlib --extern cargo_edit=target/lib/libcargo_edit-f8705a971a.rlib --cap-lints allow -l framework=CoreFoundation -l framework=Security --color always
installing
post-installation fixup
strip is /nix/store/r5mcn9vqq80v5pfqp45d7290cis7dwp4-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/70pvr3wisjlwxs6bmcsq255zbrx85ckf-cargo-edit-0.2.0/lib  /nix/store/70pvr3wisjlwxs6bmcsq255zbrx85ckf-cargo-edit-0.2.0/bin
patching script interpreter paths in /nix/store/70pvr3wisjlwxs6bmcsq255zbrx85ckf-cargo-edit-0.2.0
/nix/store/70pvr3wisjlwxs6bmcsq255zbrx85ckf-cargo-edit-0.2.0
```
