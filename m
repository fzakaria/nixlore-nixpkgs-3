From: "errge" <errge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Stdenv depcheck
Date: Mon, 25 Aug 2014 19:28:31 +0000
Message-ID: <3783.c53315229@nixpkgs.nixlore.dev>
In-Reply-To: <3783@nixpkgs.nixlore.dev>
References: <3783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3783#issuecomment-53315229
X-GitHub-Login: errge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking at this, I appreciate it!

@lethalman is right, I wanted to say exactly the same.

As a demonstration, I posted #3790 (that I wanted to post later), to show that bootstrapTools disallowing is not the only issue.

To put you guys in context, what I plan to do is have 2 more stages, to have a glibc rebuilt with GCC 4.8 (and then a GCC that links against that Glibc obviously).  I do this for two reasons.

Having a Glibc in production which is compiled by an ancient compiler seems to be a bad idea bug/performance wise (but to be fair, I didn't do any benchmarks or testsuite runs).  But other distros build their glibcs with recent gcc, so that seems to be a good idea.

Second reason is once we have the solution for the first reason, we can actually fix the gcc_s issue in a reasonable way: we can put libgcc_s into glibc out path, where pthread_cancel looks for it.  Without worrying of version mismatch as @edolstra pointed out earlier.

And my point is, that this file will get a little bit more complicated (not much really), but having bootstrapTools in our dependencies won't be our only worry.  As we now have two zlibs because of a mistake, we could have two Glibcs or GCCs.

This is why I'm implementing this safety features before the real features, because I want to make my life easier and safer while doing the meaningful work.

I see two possible ways continuing:
- I implement allowedReferencesRec in nix,
- I remove deepSeq from the implementation of allowReferencesRec, I can also remove overrideDerivation (because what I need is a much simpler, way less hacky overrideDerivation too, that I can just inline),
- I don't use the allowedReferencesRec implementation at all, but implement a derivation that checks the end result stdenvLinux after the last step (actually I already have this commit ready, as this was my first implementation, but then I found allowedReferences and went with that).

I don't prefer the first solution, as I the Nix language is already expressive enough, no need for extensions.  But happy to do it if you guys prefer.

From the second and third, I prefer the second more, as having one big check at the end makes development slower (as if you make a mistake, you only fail at the end, never in the middle during compilation), but this is not a hard preference.

@edolstra: any other ideas, comments?
