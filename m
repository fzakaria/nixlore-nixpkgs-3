From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Fri, 01 Dec 2017 13:17:19 +0000
Message-ID: <31150.c348492218@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#issuecomment-348492218
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When  Ibuild carnix, I now get weird output:

```
grahamc@Morbo> nix-build . -A carnix --check                                                                         ~/projects/nixpkgs
checking path(s) ‘/nix/store/gbsh4sa72bvsmx4sdn3kghwg7hkbinkd-rust_carnix-0.4.14’
unpacking sources
unpacking source archive /nix/store/m9k3s78r7ckrsyymxmkn8a8nw8i7752y-rust
source root is rust
patching sources
configuring
no configure script, doing nothing
building
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gbsh4sa72bvsmx4sdn3kghwg7hkbinkd-rust_carnix-0.4.14
stripping (with flags -S) in /nix/store/gbsh4sa72bvsmx4sdn3kghwg7hkbinkd-rust_carnix-0.4.14/lib 
patching script interpreter paths in /nix/store/gbsh4sa72bvsmx4sdn3kghwg7hkbinkd-rust_carnix-0.4.14
checking for references to /tmp/nix-build-rust_carnix-0.4.14.drv-0 in /nix/store/gbsh4sa72bvsmx4sdn3kghwg7hkbinkd-rust_carnix-0.4.14...
/nix/store/gbsh4sa72bvsmx4sdn3kghwg7hkbinkd-rust_carnix-0.4.14


$ tree result
result
└── lib
    └── link

1 directory, 1 file


$ cat result/lib/link 
-L native=/nix/store/k8w14fl6hg9mphj1dks2ns1p5pr011mz-sqlite-3.21.0/lib
-L native=/nix/store/xfnqp5fvcnwvgfb6jn679smlgd81rfcp-rust_backtrace-sys-0.1.16/lib/backtrace-sys.out/.libs
-l sqlite3
-l static=backtrace
```
