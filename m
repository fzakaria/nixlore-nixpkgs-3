From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage fetch-builder.sh fails if package doesn't contain Cargo.lock
Date: Sat, 12 Dec 2015 19:14:11 +0000
Message-ID: <8186.c164176883@nixpkgs.nixlore.dev>
In-Reply-To: <8186@nixpkgs.nixlore.dev>
References: <8186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8186#issuecomment-164176883
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I see you (@wizeman) bumped the rust registry. Thanks! I didn't push my changes because I'm still getting this error:

```
 $ nix-build
these derivations will be built:
  /nix/store/irh1bzs62nl1945r2s0qhincqxxy0v0n-capnpc-rust-2015-12-07-fetch.drv
  /nix/store/qb82bk1afwk4nw246b8al9wqz8960gjm-capnpc-rust-2015-12-07.drv
building path(s) ‘/nix/store/np6lscwhvrzpq1i85r32hd9121vgi717-capnpc-rust-2015-12-07-fetch’
unpacking sources
unpacking source archive /nix/store/ajg9bss9rnh8xip6rngih5xlvs1h5ph8-capnpc-rust-1123a4f5de32f0300f1a6b8014b6c3525e170fa9-src
source root is capnpc-rust-1123a4f5de32f0300f1a6b8014b6c3525e170fa9-src
installing
Fetching /tmp/nix-build-capnpc-rust-2015-12-07-fetch.drv-0/capnpc-rust-1123a4f5de32f0300f1a6b8014b6c3525e170fa9-src to /nix/store/np6lscwhvrzpq1i85r32hd9121vgi717-capnpc-rust-2015-12-07-fetch
Using rust registry from /nix/store/10xg2m3cqg68rdx9g4ms5gq5rbyxxj92-rustRegistry-2015-11-01-a0534d1
    Updating registry `file:///nix/store/10xg2m3cqg68rdx9g4ms5gq5rbyxxj92-rustRegistry-2015-11-01-a0534d1`
no matching package named `capnp` found (required by `capnpc`)
location searched: registry file:///nix/store/10xg2m3cqg68rdx9g4ms5gq5rbyxxj92-rustRegistry-2015-11-01-a0534d1
version required: = 0.5.3
versions found: 0.5.0, 0.4.4, 0.4.3, ...
/nix/store/h84kc62s87mknjrln5rd6s332zfxfrk5-stdenv/setup: line 124: showBuildStats: unbound variable
builder for ‘/nix/store/irh1bzs62nl1945r2s0qhincqxxy0v0n-capnpc-rust-2015-12-07-fetch.drv’ failed with exit code 101
cannot build derivation ‘/nix/store/qb82bk1afwk4nw246b8al9wqz8960gjm-capnpc-rust-2015-12-07.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/qb82bk1afwk4nw246b8al9wqz8960gjm-capnpc-rust-2015-12-07.drv’ failed

```

If the registry is bumped why does it print this line: `Using rust registry from /nix/store/10xg2m3cqg68rdx9g4ms5gq5rbyxxj92-rustRegistry-2015-11-01...`?
