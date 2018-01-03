From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stdenv: perform checks only when evaluating .drv and .out
Date: Wed, 03 Jan 2018 15:52:27 +0000
Message-ID: <33057.c355046464@nixpkgs.nixlore.dev>
In-Reply-To: <33057@nixpkgs.nixlore.dev>
References: <33057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33057#issuecomment-355046464
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat @edolstra Just saw this (edits don't get mailed :[)

> EDIT: well, we might e.g. make stdenv export meta.name without doing the checks while keeping .name guarded...

and, actually, I think I'm okay with this as a temporary measure. See the newly pushed stuff.

The problem from #22277 is still present in `nix` and something like NixOS/nix#1771 should still be merged, but the current version doesn't _require_ NixOS/nix#1771 to keep `nix-env -qa` usable.

The results of `nix-env -qa` stay the same between before and after this patchset (i.e. "still buggy", but now its not my fault).

I hope there are no objections to this now.

Lets merge this, then I'm gonna patch #32424 with some more temporary workarounds, and then we can discuss how to make everyone happy with something like NixOS/nix#1771 without holding back #32424 and patches that are queued to follow.
