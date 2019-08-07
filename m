From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup.sh: rewrite stripHash
Date: Wed, 07 Aug 2019 23:09:31 +0000
Message-ID: <66161.rc311799139@nixpkgs.nixlore.dev>
In-Reply-To: <66161.rc311777759@nixpkgs.nixlore.dev>
References: <66161@nixpkgs.nixlore.dev> <66161.rc311777759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66161#discussion_r311799139
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -802,14 +802,17 @@ dumpVars() {
>  # Utility function: echo the base name of the given path, with the
>  # prefix `HASH-' removed, if present.
>  stripHash() {
> -    local strippedName
> +    local strippedName casematchOpt=0

FWIW, I measured it and `shopt -s nocasematch; shopt -u nocasematch` is somewhere around 80x faster (on my machine) than `( shopt -s nocasematch )`. More generally (again on my machine), `shopt -s nocasematch; shopt -u nocasematch` takes <10µs whereas spawning a subshell takes at least 650µs.

This seems like a tiny difference, but imagine if I'm running `stripHash` on 1000 files. That 650µs turns into 650ms. And we're already spawning a separate process for `basename` as it is.

For that matter, I'm tempted to replace the call to `basename` with more string manipulation. It seems relatively straightforward except for one thing, which is that the behavior of `basename //` is documented as being platform-specific, depending on whether the platform in question treats `//` as semantically distinct from `/`. I don't know what platforms do this (does Cygwin do this?) but the inability to replicate this edge case makes me leery about replacing the call.

**EDIT:**
I dug into the `basename` source and it is indeed Cygwin (also something called Apollo DomainOS that's so old that basename doesn't even support it, and something else called z/OS). It actually tests for support normally by checking the inodes of `/` and `//`, but hardcodes those OSes when cross-compiling.

I didn't see this in the manpage but `basename` also has support for drive letters, which it enables for Cygwin, Win32, OS/2, and DOS.

This is all to say that I'm not going to try and get rid of the explicit call to `basename`.
