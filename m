From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage fetch-builder.sh fails if package doesn't contain Cargo.lock
Date: Thu, 10 Dec 2015 15:07:48 +0000
Message-ID: <8186.c163652862@nixpkgs.nixlore.dev>
In-Reply-To: <8186@nixpkgs.nixlore.dev>
References: <8186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8186#issuecomment-163652862
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
unpacking sources
unpacking source archive /nix/store/r4rxqx4x0w8z4vbwgbqbcbsp03s45m3r-capnpc-rust-55464a598d1a2e9efc10dd6eacc21f9fb153c9c7-src
source root is capnpc-rust-55464a598d1a2e9efc10dd6eacc21f9fb153c9c7-src
installing
Fetching /tmp/nix-build-capnpc-rust-2015-12-07-fetch.drv-0/capnpc-rust-55464a598d1a2e9efc10dd6eacc21f9fb153c9c7-src to /nix/store/np6lscwhvrzpq1i85r32hd9121vgi717-capnpc-rust-2015-12-07-fetch
Using rust registry from /nix/store/10xg2m3cqg68rdx9g4ms5gq5rbyxxj92-rustRegistry-2015-11-01-a0534d1
    Updating registry `file:///nix/store/10xg2m3cqg68rdx9g4ms5gq5rbyxxj92-rustRegistry-2015-11-01-a0534d1`
no matching package named `capnp` found (required by `capnpc`)
location searched: registry file:///nix/store/10xg2m3cqg68rdx9g4ms5gq5rbyxxj92-rustRegistry-2015-11-01-a0534d1
version required: = 0.5.2
versions found: 0.5.0, 0.4.4, 0.4.3, ...
```

So the next step is to bump the rust registry right? This is done by editing this line https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/rust-packages.nix#L10 (+ adjusting the sha256) then pushing it soon afterwards? correct?
