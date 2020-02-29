From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add NIX_LD_LIBRARY_PATH
Date: Sat, 29 Feb 2020 20:20:58 +0000
Message-ID: <31263.c592990263@nixpkgs.nixlore.dev>
In-Reply-To: <31263@nixpkgs.nixlore.dev>
References: <31263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31263#issuecomment-592990263
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My `glibc/ld-fallback` branch mentioned above works without any changes (just cherry-pick that commit, it still applies cleanly) and without the caveats of this implementation has, as discussed above, though.

So, if we are to merge something like this without upstreaming the patch, then I think my implementation should be chosen over this, if only for the fact that it is not Nix-specific and can, in principle, be upstreamed (given somebody puts a bunch of effort to make `ldd` respect `LD_FALLBACK` variable; which, btw, IIRC is also a caveat here).
