From: "ben0x539" <ben0x539@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Sat, 25 Nov 2017 19:49:03 +0000
Message-ID: <31150.c346961997@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#issuecomment-346961997
X-GitHub-Login: ben0x539
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having trouble building a crate that depends on native-tls 0.1.4. Simplified: https://gist.github.com/ben0x539/5ae3e2ca933bd93ebdaccffd85541516

builds by hand:
```
$ nix-shell -p cargo rustc
[nix-shell:~/toy]$ cargo build
    Finished dev [unoptimized + debuginfo] target(s) in 0.0 secs
```
fails with carnix:
```
$ nix-build release.nix
these derivations will be built:
  /nix/store/dcxvh9bqvxpg0x0095fvhgrvyb064hxm-rust_native-tls-0.1.4.drv
  /nix/store/d5d1cjlssadnr6154y5y0161brql7jay-rust_toy-0.1.0.drv
building path(s) ‘/nix/store/7spfikfg38zxy7dv3g1yc4s97yxyjvya-rust_native-tls-0.1.4’
unpacking sources
unpacking source archive /nix/store/07pnq2w2d18x457dy6iqzljch0wxkg57-native-tls-0.1.4.tar.gz
source root is native-tls-0.1.4.tar.gz
patching sources
configuring
no configure script, doing nothing
building
Building src/lib.rs (native-tls)
Running rustc --crate-name native_tls src/lib.rs --crate-type lib -C opt-level=3 -C metadata=40cc3ebd65 -C extra-filename=-40cc3ebd65 --out-dir target/lib --emit=dep-info,link -L dependency=target/deps --extern security_framework=/nix/store/l11q3529qdji4xjddnwqp2400ckppayf-rust_security-framework-0.1.16/lib/libsecurity_framework-005d33acdd.rlib --extern security_framework_sys=/nix/store/xnmxx62fma1m5x1l6yfjr9i6yamh6n8v-rust_security-framework-sys-0.1.16/lib/libsecurity_framework_sys-bd9ec87536.rlib --extern tempdir=/nix/store/fjy0qnid4pg7aqcml1qpcdkvbhgqq6gm-rust_tempdir-0.3.5/lib/libtempdir-9342f90e62.rlib --cap-lints allow -l framework=CoreFoundation -l framework=Security --color always
error[E0599]: no method named `protocol_min` found for type `imp::security_framework::secure_transport::ClientBuilder` in the current scope
   --> src/imp/security_framework.rs:273:17
    |
273 |         builder.protocol_min(min);
    |                 ^^^^^^^^^^^^ private field, not a method

error[E0599]: no method named `protocol_max` found for type `imp::security_framework::secure_transport::ClientBuilder` in the current scope
   --> src/imp/security_framework.rs:274:17
    |
274 |         builder.protocol_max(max);
    |                 ^^^^^^^^^^^^ private field, not a method

error[E0599]: no method named `set_protocol_version_min` found for type `imp::security_framework::secure_transport::SslContext` in the current scope
   --> src/imp/security_framework.rs:328:18
    |
328 |         try!(ctx.set_protocol_version_min(min));
    |                  ^^^^^^^^^^^^^^^^^^^^^^^^

error[E0599]: no method named `set_protocol_version_max` found for type `imp::security_framework::secure_transport::SslContext` in the current scope
   --> src/imp/security_framework.rs:329:18
    |
329 |         try!(ctx.set_protocol_version_max(max));
    |                  ^^^^^^^^^^^^^^^^^^^^^^^^

error: aborting due to 4 previous errors

builder for ‘/nix/store/dcxvh9bqvxpg0x0095fvhgrvyb064hxm-rust_native-tls-0.1.4.drv’ failed with exit code 101
cannot build derivation ‘/nix/store/d5d1cjlssadnr6154y5y0161brql7jay-rust_toy-0.1.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/d5d1cjlssadnr6154y5y0161brql7jay-rust_toy-0.1.0.drv’ failed
```
I haven't had the opportunity to dig into this yet, looks like some OSX specific confusion?
