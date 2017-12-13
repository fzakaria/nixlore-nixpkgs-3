From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build working standalone executables using racket
Date: Wed, 13 Dec 2017 21:18:54 +0000
Message-ID: <11698.c351528053@nixpkgs.nixlore.dev>
In-Reply-To: <11698@nixpkgs.nixlore.dev>
References: <11698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11698#issuecomment-351528053
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know how that utility works; it may copy the binary to the store, place a symlink to the store binary near an out-of-store binary, and register that symlink as a GC root. Dependencies will be kept as long as the symlink persists.

> Meaning, wrap raco?

This is up to you. `raco` probably runs the system linker to link the final binary which is our wrapped `ld`, so the only thing it has to do is to add `-rpath /nix/store/...-gtk-.../lib` to `$NIX_LDFLAGS`.
