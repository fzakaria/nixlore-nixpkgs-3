From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Deprecate platform aliases
Date: Wed, 29 Aug 2018 17:04:59 +0000
Message-ID: <45717.c417029477@nixpkgs.nixlore.dev>
In-Reply-To: <45717@nixpkgs.nixlore.dev>
References: <45717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45717#issuecomment-417029477
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And as for my opinion on what to do with this PR: Since we currently don't yet have a set of good functions for deprecation (that would only warn at a later release), I think it's best to keep the old attributes around for compatibility without emitting any warnings. If we keep the warnings, then it might turn out similar to https://github.com/NixOS/nixpkgs/pull/44107, because a consensus wasn't reached.

Also: Having warnings and then removing them again is very bad UX, users could get confused as to why something suddenly got "undeprecated". Not showing any warnings leaves us open with the possibility of adding them later on. Once you show a warning, you can't turn back (ideally).

And lastly: It's right before the release, I'd rather not introduce controversial changes without extended, non-rushed discussion.
