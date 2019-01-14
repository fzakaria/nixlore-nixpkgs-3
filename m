From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ghc: Add `enableDwarf` flag, off by default.
Date: Mon, 14 Jan 2019 03:21:10 +0000
Message-ID: <52255.c453894213@nixpkgs.nixlore.dev>
In-Reply-To: <52255@nixpkgs.nixlore.dev>
References: <52255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52255#issuecomment-453894213
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://git.haskell.org/ghc.git/commitdiff_plain/cb882fc993b4972f7f212b291229ef9e9ade0af9 can we just fetchPatch that instead?

@Ericson2314 No unfortunately, because that commit actually has a bug: It lacks a comma in the last `+` line. (Obviously checks for syntactical correctness are a foreign concept to `autoconf`, so it went undetected for a while, and was fixed up in [this commit](https://gitlab.haskell.org/ghc/ghc/commit/126aa794743b807b7447545697b96dd165ec3e16).)

We could `fetchpatch` both commits, but at the time of writing the second one wasn't in GHC yet, and by now I'm still not sure if applying a wrong patch and then fixing it up with another one would be easier to inspect than just reading one syntax-correct patch.
