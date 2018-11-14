From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix test evaluation in restrict-eval
Date: Wed, 14 Nov 2018 12:13:41 +0000
Message-ID: <50342.c438641669@nixpkgs.nixlore.dev>
In-Reply-To: <50342@nixpkgs.nixlore.dev>
References: <50342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50342#issuecomment-438641669
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra The reason for this change is at least for `ofborg`, that appears not to pass a value for `nixpkgs` (see the ofborg failures of https://github.com/NixOS/nixpkgs/pull/50186, that no longer reproduced once tested here). It has also independently been reported at https://github.com/NixOS/nixpkgs/commit/209f8b1acd4c#commitcomment-28419462 and https://github.com/NixOS/nixpkgs/pull/50233.

Now, I hoped it was the reason why hydra appears to have no evaluations in the last 3 days on `nixos-unstable`. If that's not it, then I don't see how it can be related to https://github.com/NixOS/nixpkgs/pull/50233, so maybe it isn't? I can't reproduce locally any of the issues linked above with this change, at least.

As for `fetchGit`, wouldn't that result in IFD just like `cleanSource` does (before this PR)? Also, I'd think users would actually expect their local (uncommitted) nixpkgs patches to be taken into account when they build it locally.

(by the way, just in case: I noticed hydra didn't have a successful evaluation in 3 days just earlier today, otherwise I'd likely have asked someone to backout https://github.com/NixOS/nixpkgs/pull/50233 if it took me 3 days to come up with this fix)
