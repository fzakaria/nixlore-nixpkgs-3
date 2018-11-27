From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Carnix: 0.8 -> 0.9
Date: Tue, 27 Nov 2018 19:01:12 +0000
Message-ID: <50923.c442176994@nixpkgs.nixlore.dev>
In-Reply-To: <50923@nixpkgs.nixlore.dev>
References: <50923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50923#issuecomment-442176994
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cache has changed, it no longer needs sqlite and uses plain text instead. Carnix 0.9.1 has a bug in that part actually, which was fixed by Carnix 0.9.2. I'd prefer to keep working on compiling Rust to WASM using this before submitting a new PR.

`carnix merge` takes several versions of `crates-io.nix` as input, and outputs a merger of them. These files need to have been produced with carnix >= 0.9, as the parsing is extremely basic and relies on markers placed in the file.

The idea is that contributors submit the larger single `crates-io.nix` in their PRs. When Carnix reaches 1.0, we will need to check that these commits only add to that file. There is not "per crate" `crates-io.nix`, only a `Cargo.nix`.

I wonder what the Hydra will think of that. Will it speed up release mode deployments by pre-compiling common libraries? That would be very cool and would make Nix the most convenient platform for writing web services in Rust.
