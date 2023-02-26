From: "nekoniaow" <nekoniaow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove NIX_CFLAGS_COMPILE where possible
Date: Sun, 26 Feb 2023 03:34:08 +0000
Message-ID: <79303.c1445259823@nixpkgs.nixlore.dev>
In-Reply-To: <79303@nixpkgs.nixlore.dev>
References: <79303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79303#issuecomment-1445259823
X-GitHub-Login: nekoniaow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I don't think the distinction in the above 2 posts matters for what I'm proposing:
> > That if there's a cleaner way to pass something to the build system, use that instead of the NIX_CFLAGS_COMPILE hack.
> 
> It does. Given that build systems are complicated, messy, and when they change they change more dramatically than the actual code, `NIX_CFLAGS_COMPILE` is actually the clean option. That's why `buildInputs` first of all does that, and then maybe possibly some hooks pass stuff for build systems.
 
This misses @nh2 's point which is that those usages should be removed when they are not necessary.

Your point seems to be that `NIX_CFLAGS_COMPILE` should never be removed in any case because it's the only way that works.
