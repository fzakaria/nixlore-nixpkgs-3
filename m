From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPackages.clippy: init at rust-1.36.0
Date: Thu, 15 Aug 2019 15:02:25 +0000
Message-ID: <66681.c521673694@nixpkgs.nixlore.dev>
In-Reply-To: <66681@nixpkgs.nixlore.dev>
References: <66681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66681#issuecomment-521673694
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently debugging:
```
cargo clippy -- -D clippy::all 

error: failed to run `rustc` to learn about target-specific information

Caused by:
  process didn't exit successfully: `/nix/store/69hb0j56ds87l8xmijm0cg2ngdkc73dm-clippy-1.36.0/bin/clippy-driver /nix/store/yly9ihpxm0w19p4hdmkx6nrpja18kj7h-rustc-1.36.0/bin/rustc - --crate-name ___ --print=file-names -W rust-2018-idioms -D warnings --crate-type bin --crate-type rlib --crate-type dylib --crate-type cdylib --crate-type staticlib --crate-type proc-macro` (signal: 6, SIGABRT: process abort signal)
--- stderr
dyld: Library not loaded: @rpath/librustc_driver-ec53b32ba44677b6.dylib
  Referenced from: /nix/store/69hb0j56ds87l8xmijm0cg2ngdkc73dm-clippy-1.36.0/bin/clippy-driver
  Reason: image not found
```
