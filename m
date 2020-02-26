From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust Application Migration to fetchCargoTarball Implementation
Date: Wed, 26 Feb 2020 03:32:53 +0000
Message-ID: <79975.c591221214@nixpkgs.nixlore.dev>
In-Reply-To: <79975@nixpkgs.nixlore.dev>
References: <79975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79975#issuecomment-591221214
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems like if there were non-ASCII characters, it wouldn't have worked the second time I tried (?).

Indeed, that's true, I was mainly just bringing this up because it's one known deficiency of fixed-output derivations on Mac to watch out for.

Did you see anything interesting in the build output, like Cargo failing or choking out on network access but somehow not killing the build?  What happens if you run `nix-store --delete` on the package and `cargoDeps` attribute and rebuild from scratch?  I've built these a few hundred times with Cargo on Linux and haven't noticed an issue yet, and we have some test cases and stripping logic to make Cargo deterministic, but if you have a way to reproduce this (your package worked first try on my machine) I'd be happy to dig into it.
