From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [static] bintools: missing -lz
Date: Fri, 06 Dec 2019 19:44:22 +0000
Message-ID: <71813.c562711710@nixpkgs.nixlore.dev>
In-Reply-To: <71813@nixpkgs.nixlore.dev>
References: <71813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71813#issuecomment-562711710
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry @nmattia, I hadn't seen this until now.

> will auto detection will

Oops, I much grammar.

> The way I parse it now it "if true, then auto detection doesn't work".

Yes, that's what I meant.

For the intent see commit aa99a263cc9d2deba40dd6c0bd31b03eda1e7ffe. Before, it was completely confusing to judge which combination of flags resulted in a split-output being created and which would not. And split-outputs don't work well with `pkg-config`.

The proper fix is what @malbarbo did in his PR:

> `binutils` builds now thanks to #74485

Namely this line: https://github.com/NixOS/nixpkgs/pull/74485/files#diff-d125f8cf97a8da782a42f2f648415cd9R88

If you want to backport it to 19.09, I've resolved the merge-conflicts here:

https://github.com/NixOS/nixpkgs/compare/release-19.09...nh2:issue-71813-pr-74485-backport-19.09
