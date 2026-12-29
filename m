From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Tue, 29 Dec 2026 00:45:28 +0000
Message-ID: <596488.c8169535531@nixpkgs.nixlore.dev>
In-Reply-To: <596488@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#issuecomment-8169535531
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229004528.L__0bdmzixHabFqHkplSsdFSfJuOHO57SNWZorjb73k@z>

> LLVM 23 is now the default on master, and https://github.com/NixOS/nixpkgs/pull/598316 is merged. Is there anything else preventing this from moving forward? (The UCRT change could be kept, but it would be nice to drop if it since it’s apparently not required.)

Personally I'm a bit skeptical of how it is its own package, it looks quite similar, too similar to the fex package. For example it would need to be updated independently. I'm also not sure how to feel about the package having two totally different definitions depending on the platform (the real derivation on Windows platforms vs a recursive symlinkJoin of itself on other platforms cross compiled for Windows). I feel like that is much better done in e.g. a nix-darwin module or something.

I am not gonna lie, I had this PR to review in my notifications for a while but had tons of other stuff to do 😅 So I am sorry for only replying now (the GitHub notification was a great reminder), but I did manage to make an alternate version that makes it part of the existing fex package, [here](https://github.com/andre4ik3/nixpkgs/commit/3c2ae7e85b0c2a6df3339f89665e81cbfee49ab9). Also the wine derivation in the wine PR strips the entitlement codesigning in the fixup phase, but that's unrelated to this PR, (coincidentally I have, for a completely unrelated thing, been working on [a tool to declaratively manage AMFI exceptions](https://github.com/andre4ik3/amfi), but it needs proper entitlements preserved on the binary)
