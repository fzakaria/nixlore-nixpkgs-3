From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust Application Migration to fetchCargoTarball Implementation
Date: Sat, 29 Feb 2020 01:42:10 +0000
Message-ID: <79975.c592807311@nixpkgs.nixlore.dev>
In-Reply-To: <79975@nixpkgs.nixlore.dev>
References: <79975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79975#issuecomment-592807311
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be great if you could add a similar poison mechanism to what we are doing in #80953, so that cargo updates force the `cargoSha256` hashes to be changed.

Interesting, we do in fact have some poisoning here: the `cargoSha256` will validate that its lockfile is in sync with `src`, and error out the build immediately if not.  This means there's no risk that you use the "wrong" fetcher with the "wrong" `cargoSha256`, because an attempt to do so will immediately result it an error that the `Cargo.lock` file is out of sync or cannot be found.  On this particular change, there's a second level of erroring, which is that the `cargoDeps` derivation is no longer a recursive hash and has a different `name`, just like in the Bazel poisoning.

One cautionary tale is that the reason a couple packages can't be updated yet (https://github.com/NixOS/nixpkgs/pull/80262) is that the poisoning mechanism itself has a bug for certain packages (even though the underlying builder is fine) :)

I haven't been around in the Rust ecosystem long enough to have an idea if Cargo materially changes the vendor directory layout on updates, but if it does I'll look into adding a version poison on this.  That'd be really unfortunate, though, because having to change 200+ fixed output derivations is an expensive amount of churn :/
