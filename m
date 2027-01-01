From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] unpackerr: 0.16.1 -> 1.1.1, nixos/unpackerr: configure via environment variables
Date: Fri, 01 Jan 2027 23:15:26 +0000
Message-ID: <581672.c8293336462@nixpkgs.nixlore.dev>
In-Reply-To: <581672@nixpkgs.nixlore.dev>
References: <581672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581672#issuecomment-8293336462
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And from what I remember when I made my PR, there should be 2 commits in the end: module update and maintainer addition.

Hmm let me modulate that a little bit: one should strive for atomic commits, with an eye for the git history and `git blame` in a way that tells a story about the _why_ rather than the _how_.

As much as possible, one should make small changes that build on each other (e.g: formatting -> lint fixes -> refactor -> feature A -> feature B).

In this case, I'd probably do something like:

* version bump
* maintainer changes
* module clean ups (I'd do it as a couple commits, but I'm more of an extremist)
* settings migration
* test clean ups
* new tests
