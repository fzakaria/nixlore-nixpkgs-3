From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildenv: read propagated-user-env-packages line-by-line
Date: Sun, 23 Jul 2017 17:42:48 +0000
Message-ID: <27427.c317269416@nixpkgs.nixlore.dev>
In-Reply-To: <27427@nixpkgs.nixlore.dev>
References: <27427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27427#issuecomment-317269416
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right. Merging those two PRs into nix, merging this PR into master and
updating nix in nixpkgs would probably work for most users, but not in
every possible case.

The problem is that 3cb745d5a69018829ac15f7d5a508135f6bda123 silently
breaks nix semantics.

For instance, if one uses nix on non-NixOS system or doesn't use
nixos-rebuild on NixOS-like system then doing all of the above actions
will still leave one with an old version of nix that will build unusable
things without producing any errors. That's bad.

I see no other way to fix that except to revert
3cb745d5a69018829ac15f7d5a508135f6bda123 first, and then maybe pick it
back when everything else gets merged (note that you'll have to update
nixpkgs nix version check to ask for the new nix since that's a
backwards-incompatible change).

I puzzles me why you care about those newlines so much, just
`sed 's/ /\n/'` them on display or something if you read those
generated files so often.

/cc @edolstra because of his seal of approval on #27284
