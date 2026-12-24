From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: enable structuredAttrs by default
Date: Thu, 24 Dec 2026 19:29:28 +0000
Message-ID: <580477.c8044059535@nixpkgs.nixlore.dev>
In-Reply-To: <580477@nixpkgs.nixlore.dev>
References: <580477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580477#issuecomment-8044059535
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224192928.F47cIGwcY35LwMb_HljEqoqO8FWkyvhZKzE69jLyQYE@z>

This is now at zero changed packages compared to my stacked branch and I think I have opened PRs for everything in there. Every rebase is revealing new unreproducible packages, though, so that number may go up again. I don't think fixing them will be a good use of time, the stuff that appeared so far has not been significant.

There are at least four remaining PRs that need to land before this one (https://github.com/NixOS/nixpkgs/pull/606552, https://github.com/NixOS/nixpkgs/pull/606561, https://github.com/NixOS/nixpkgs/pull/606563, https://github.com/NixOS/nixpkgs/pull/606564) and a couple more where I would like a second pair of eyes (to merge separate from this PR). I would not block this on my remaining trivial Go-related structuredAttrs PRs; they don't do anything this one won't take care of.

I will compile the list of important dependencies later today or tomorrow. If someone wants to push this forward in the meantime, please look through the PRs linked above and my other structuredAttrs ones.

I will also keep this PR a draft until at least the important stuff has landed and I rebased this branch.

Current statistics with the eval comparison from CI (`eval_identical` is stuff (indirectly) changed by open PRs):
```
summary:
  total: 2988
  eval_unfree: 53
  eval_insecure: 7
  eval_identical: 116
  build_both_broken: 38
  rewrite_identical: 2774
```
