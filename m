From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP/RFC: stdenv: deprecate passing a string for configureFlags
Date: Thu, 25 Aug 2016 21:55:45 +0000
Message-ID: <15799.c242554757@nixpkgs.nixlore.dev>
In-Reply-To: <15799@nixpkgs.nixlore.dev>
References: <15799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15799#issuecomment-242554757
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat to be clear - in the other PR  (#17886), mkDerivation converts attrset -> list of strings (`cmakeFlags.extraArgs` is appended here) -> single tab-separated string. Not sure if that's what you mean by "converted ... in the nix language already".

No problem with waiting for 16.09 branch-off. This PR needs to be updated (e.g. ad automatic tab escaping), and I've realized after #17886 this approach works much better with `overrideAttrs` (introduced in that PR) instead of `overrideDerivation`, which will be a big docs change.

I agree that throwing warnings at end-users is not the most helpful, but there should be some way of notifying maintainers of these packages to update them. In this case since both strings and lists are supported now we could ask maintainers to start changing `configureFlags` to lists now, and then this PR will just disallow strings later (and use the tab separation).
