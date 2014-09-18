From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargoSnapshot: Add package
Date: Thu, 18 Sep 2014 14:12:22 +0000
Message-ID: <4074.c56043610@nixpkgs.nixlore.dev>
In-Reply-To: <4074@nixpkgs.nixlore.dev>
References: <4074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4074#issuecomment-56043610
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@madjar In short, right now I agree with you (for the most part).

I think it's a bit irrelevant whether the Rust compiler links to Rust libraries statically by default, as even if this is true, it can be easily changed by setting the "crate_type" attribute of the library to "dylib". This is not totally unprecedented, as even today we do something similar with C libraries: in many cases they default to also building a static version of the library, but I think we usually disable this.

So I think that at least in theory, we could have Rust libraries in nixpkgs as regular Nix packages, just like libraries in other languages, and then have various Rust applications link to them dynamically.

But I think that currently this is not feasible, because currently most Rust libraries do not seem to make traditional releases, so Rust binaries simply link to specific git commits.

So IMHO, I think that at least for now, we should go with one of your approaches. I also agree that the second option seems more future-proof.
