From: "maurer" <maurer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Adding some Jane Street packages at version 0.9 (in progress)
Date: Fri, 05 May 2017 22:10:59 +0000
Message-ID: <25534.c299587469@nixpkgs.nixlore.dev>
In-Reply-To: <25534@nixpkgs.nixlore.dev>
References: <25534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25534#issuecomment-299587469
X-GitHub-Login: maurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new builder seems fine, but rather than just upgrading everything either all at once, or piecemeal, what I'd suggest doing instead is temporarily making `sexplib_0_9` packages and the like, leaving the default sexplib in place, that way we can process adding packages one at a time. Once we get everything relevant to `_0_9`, we can examine making that the default version bump to that all at once.

I don't think sexplib is one of the culprits, but istr there being some api breakage on the 113->0.9 transition.

tl;dr
I think we should add 0.9 versions of packages as we can, and when we have a complete working set, use `nox-review` and friends to see if it's safe to make it the new default, then drop 113.x
