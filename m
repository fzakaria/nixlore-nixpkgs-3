From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libc: set the 'zonedir' from tzdata package
Date: Fri, 02 May 2014 07:03:16 +0000
Message-ID: <2447.c41997253@nixpkgs.nixlore.dev>
In-Reply-To: <2447@nixpkgs.nixlore.dev>
References: <2447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2447#issuecomment-41997253
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So we're talking about two issues here:
1. Making tzdata a dependency of glibc makes the system purer
2. The current system is broken outside of NixOS and depends on TZDIR

@klao I agree that doing it the Nix way is the purest and nicest way.
It does have the side-effect that even on (hypothetical) long-term-stable branches you'll have to re-download and store a large part of your system several times a year for tiny security updates to packages. The actual content of the files won't change much so optimization is possible.

On the other hand, we have the problem right now of glibc not finding the zoneinfo on other platforms, and the fix for that is quick, with the configuration method you show here.

Personally I would prefer fixing it with your fix and optimize Nix for the rebuilding everything/downloading-unchanged-files case, but if @edolstra doesn't want that then issue 2 should be addressed.
