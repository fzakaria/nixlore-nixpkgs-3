From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] a2ps: fix build
Date: Sat, 15 Oct 2016 14:45:39 +0000
Message-ID: <19483.c253988482@nixpkgs.nixlore.dev>
In-Reply-To: <19483@nixpkgs.nixlore.dev>
References: <19483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19483#issuecomment-253988482
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this fix it for good?

@grahamc As far as I could tell, yes.

You know how make detects object files needing recompilations or not and reports `make: `foobar.o' is up to date.`and the likes? I'm guessing\* parallel \ prolong builds create a date\time deviation between whatever autotools uses to determine this which leads to a parser recompilation. That is, an m4\yacc dependency.

Anecdotally, I've run the the build 20 times with m4\yacc and haven't seen a failure while doing the same without m4\yacc and seeing failures 9/20 times.

Btw, if you have other packages having parallel builds troubles, it will be worth looking at the logs to see similar yacc\m4 issues and adding those there as well. It can potentially save a lot of hydra compute time assuming I'm right about all of this.

*Stressing the "guess" part here since I haven't looked at the code to verify this.
