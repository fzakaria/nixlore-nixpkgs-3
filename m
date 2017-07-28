From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add docFn to lib, to automatically generate documentation for lib functions
Date: Fri, 28 Jul 2017 12:51:32 +0000
Message-ID: <23505.c318643635@nixpkgs.nixlore.dev>
In-Reply-To: <23505@nixpkgs.nixlore.dev>
References: <23505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23505#issuecomment-318643635
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just now there was a discussion again on IRC about this PR as well as #27394. Comparing the two,
this one seems neater because you won't have the problem of strings/sets of documentation ending up in your sets. As @zimbatm and @Profpatsch pointed out, there may indeed be performance implications.

@LnL7 and @grahamc just had the idea of rewriting the documented functions to just the bare functions when evaluating the fixpoint when something like `docs ? false` is passed.
