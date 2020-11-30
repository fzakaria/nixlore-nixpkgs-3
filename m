From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc with musl target
Date: Mon, 30 Nov 2020 03:14:28 +0000
Message-ID: <71195.c735520370@nixpkgs.nixlore.dev>
In-Reply-To: <71195@nixpkgs.nixlore.dev>
References: <71195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71195#issuecomment-735520370
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works (using Rust 1.45):
```
with import <nixpkgs> {}; pkgsStatic.fd.override {
  rustPlatform = makeRustPlatform rustPackages_1_45;
}
```
And this works as well (using Rust 1.47, but using a different, I guess unwrapped, linker):
```
with import <nixpkgs> {}; pkgsStatic.fd.overrideAttrs (oA: {
  CARGO_TARGET_X86_64_UNKNOWN_LINUX_MUSL_LINKER = "${llvmPackages_10.lld}/bin/lld";
})
```
