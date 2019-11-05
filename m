From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc with musl target
Date: Tue, 05 Nov 2019 07:49:04 +0000
Message-ID: <71195.c549703538@nixpkgs.nixlore.dev>
In-Reply-To: <71195@nixpkgs.nixlore.dev>
References: <71195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71195#issuecomment-549703538
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I just ran into this when investigating moving the `firecracker` derivation to be build-from-source. I can build the `x86_64-unknown-linux-gnu` target just fine, but the upstream project recommends using the `x86_64-unknown-linux-musl` target (and this is important since it provides its' own "jailer" that doesn't know about Nix).

It'd be convenient if I could just give `target = "x86_64-unknown-linux-musl";` to `rustPlatform.buildRustPackage`, but that doesn't work today.
