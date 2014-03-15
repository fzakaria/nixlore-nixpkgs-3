From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: document why versionedDerivation should not be used
Date: Sat, 15 Mar 2014 12:34:59 +0000
Message-ID: <1957.c37724654@nixpkgs.nixlore.dev>
In-Reply-To: <1957@nixpkgs.nixlore.dev>
References: <1957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1957#issuecomment-37724654
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK just scanned through. Off the top of my head I can think of two reasons to be against `versionedDerivation`:
1. It _should_ be harder to maintain multiple versions than just one. Yes, it is sometimes necessary, but whenever we can we should aim to reduce our support load to a single version.
2. In my experience, the difference between different versions of the same package almost never comes down to just the `src` being different, and you end up having conditionals everywhere that don't actually make the work any easier.

As @peti said, it's really not that hard to edit multiple files, and in the common case you shouldn't have to at all.

But as I said in my previous comment, the more important issue to me is that we should not have open PRs that don't conform to the current standards where the author is unwilling to adapt them. PRs should not be the vehicle for suggesting policy changes, issues like this one are a better place. The flip side to that is that people who hold strongly to the policy ( @edolstra in this case) should be willing to respond to such issues when they come up.
