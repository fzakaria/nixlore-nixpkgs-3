From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage: cargo-vendor upgrade broke cargoSha256 hashes
Date: Wed, 01 May 2019 23:33:10 +0000
Message-ID: <60668.c488492113@nixpkgs.nixlore.dev>
In-Reply-To: <60668@nixpkgs.nixlore.dev>
References: <60668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60668#issuecomment-488492113
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reverted #57017 in a branch on my fork. My x86_64-linux laptop doesn't complain about the hash sum - as before. The aarch64-linux community box also doesn't complain anymore. Can anyone else confirm this?

```console
$ git clone https://github.com/andir/nixpkgs.git -b rust-hashmismatch --depth 1 test
$ cd test
$ nix-build -A rainicorn.cargoDeps --check
$ nix-build -A rust-cbindgen.cargoDeps --check
```
