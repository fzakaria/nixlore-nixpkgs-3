From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust compiler does not build on Raspbian Linux (Raspberry Pi 4)
Date: Fri, 01 Nov 2019 20:27:17 +0000
Message-ID: <72473.c548938956@nixpkgs.nixlore.dev>
In-Reply-To: <72473@nixpkgs.nixlore.dev>
References: <72473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72473#issuecomment-548938956
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

armv7l is a Debianism that we've adopted. But "armv7" and "armv7l" are identical so it shouldn't be an issue. Rust should pick this up from LLVM which recognizes both.

Adding another check here should fix the issue:

https://github.com/matthewbauer/nixpkgs/blob/static-nix/pkgs/build-support/rust/build-rust-crate/build-crate.nix#L20
