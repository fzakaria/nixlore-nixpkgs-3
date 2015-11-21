From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rustc not supported on OS X?
Date: Sat, 21 Nov 2015 06:52:45 +0000
Message-ID: <10864.c158596553@nixpkgs.nixlore.dev>
In-Reply-To: <10864@nixpkgs.nixlore.dev>
References: <10864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10864#issuecomment-158596553
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andrewrynhard @vcunat I have a fix for this but it's based on the `sandbox-profiles` branch and I'd like that to be merged in first. Just a couple changes are necessary:
- Build llvm as a shared library on Darwin. This requires `NIX_LDFLAGS = "-rpath ${llvm}/lib"` to be added to packages that directly link with llvm, which right now are clang and rustc.
- Allow impure dependencies on `/bin/cat`, `/usr/lib/libedit.3.dylib`, and `/etc/hosts` to rustc. These could all be edited out at some point but it's not worth the effort right now.

Some other non-obvious changes are required to get cargo working properly, and they'll be included in the commit that I eventually make to master (unless you want to cherry-pick my changes now, which I'm happy to make available).
