From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRustCrate: overridable stdenv, and propagatedBuildInputs
Date: Wed, 01 May 2019 12:06:16 +0000
Message-ID: <58212.c488266877@nixpkgs.nixlore.dev>
In-Reply-To: <58212@nixpkgs.nixlore.dev>
References: <58212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58212#issuecomment-488266877
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding requiring a giant Cargo.lock:

Not sure if you saw my idea in one of the previous carnix bumps that we could just iterate through all the packages that we know are using buildRustCrate (on a high-level, not all the crates-io.nix packages) and then re-generate the index with those.

I hacked a very simple & error proune PoC https://gist.github.com/andir/c637c78450e6ae7815d98e7fa08d45dd

We could probably eliminate the `getSource` hack there if we would provide the `Cargo.toml` and `Cargo.lock` files as additional outputs of each of the crates. We would then just need the part where we iterate (and probably harder list) all the relevant packages.
