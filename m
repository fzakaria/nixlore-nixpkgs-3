From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustc: build with system llvm and jemalloc
Date: Wed, 07 Nov 2018 17:56:27 +0000
Message-ID: <49557.c436717288@nixpkgs.nixlore.dev>
In-Reply-To: <49557@nixpkgs.nixlore.dev>
References: <49557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49557#issuecomment-436717288
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the modified diff that compiles on Darwin:

https://gist.github.com/danieldk/127bf63c7ebcff0d7b0e9c21d482dd04

Changes:

* Add linker flag `-lc++` to `NIX_LDFLAGS` on Darwin.
* In `postPatch`, remove `je_` prefix in jemalloc symbol names on Darwin.

Tested:

* nix-index derivation: succeeds
* fd derivation: fails in unit tests with:
  ```
  error: process didn't exit successfully: `/private/tmp/nix-build-fd-7.2.0.drv-0/source/target/debug/deps/tests-090b3e427c9f00ad` (signal: 11, SIGSEGV: invalid memory reference)
  ```
* Some of my own crates (so far, so good).

This seems to solve the failing doctest problem.
