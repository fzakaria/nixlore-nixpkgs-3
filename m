From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rng-tools: 6.7 -> 6.8
Date: Fri, 08 Nov 2019 09:32:45 +0000
Message-ID: <73007.c551455441@nixpkgs.nixlore.dev>
In-Reply-To: <73007@nixpkgs.nixlore.dev>
References: <73007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73007#issuecomment-551455441
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I looked at the individual patches and noticed that argp-standalone can now be used (https://github.com/nhorman/rng-tools/commit/ddecdb58b032b77f4519fccdb1b57df9eebb5ce0). It's needed when using musl because that doesn't include argp.

`argp-standalone` can just be added to `buildInputs`. The configure script only links it, if the libc doesn't provide it. I checked that the closure doesn't include it, when building with glibc.

I don't know, however, how to build just this package with musl to verify that that works.
Do you?

`nix-build -A pkgsCross.musl64.rng-tools` and `nix-build -A pkgsMusl.rng-tools` seem to build all dependencies with musl, too.
