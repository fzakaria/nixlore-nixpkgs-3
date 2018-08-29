From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Deprecate platform aliases
Date: Wed, 29 Aug 2018 15:45:08 +0000
Message-ID: <45717.c417001665@nixpkgs.nixlore.dev>
In-Reply-To: <45717@nixpkgs.nixlore.dev>
References: <45717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45717#issuecomment-417001665
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm :+1: for the rename.

But after similar things of mine were reverted in #44107 (https://github.com/NixOS/nixpkgs/pull/44107#issuecomment-410408564), 4d1332e507fe55103bc5ddd0a384447dc7833e12 and 5c897b4effc4f51b2d6aa5dba158a839b179d964 I now surmise that many people here simply hate the warning messages.

Please enlighten me if there's another explanation. But if the rename + alias doesn't break anything (as it should) what is the argument against having better names, except the warnings? Not to say that this argument does not have a point, as things that have changed recently are more likely to change again soon, so disliking messages that point to the places that you are likely to change multiple times has a point.

Which bring me to the suggestion I was thinking about since those reverts. Can't we adopt two-step rename-deprecation process in Nixpkgs (similarly to how we do that and many similar things in SLNOS)?

I mean,

- commonly in nixpkgs: rename + alias + deprecation warning -> (possibly multiple times) -> eventual deletion of the old attrs;
- commonly in SLNOS: rename + alias -> (possibly multiple times) -> deprecation warning when things got stable -> eventual deletion.

This way we can change our minds about the names multiple times without most users even noticing.

(I passionately want #44107 reverted and the rename plan outlined in https://github.com/NixOS/nixpkgs/pull/44107#issuecomment-410408564 continued, but doing it after #44107 is now awkward, exactly because of those rename warnings people care so much about.)

In SLNOS we frequently mark patches as "apply no sooner than <date/release>", i.e. in this case of this PR we would do:

- schedule rename + alias in a week (or apply immediately);
- schedule deprecation warning for the next release;
- schedule deletion for the release after the next release.

The beauty of the scheme is that you make all of those in a single go, split them into parts, schedule them in pieces for everyone else, but then always carry and apply the whole patchset in your local branch. This way, if something breaks, you notice it almost immediately and can then rebase and fix the scheduled but not yet applied patches for everyone.

Inb4 "this should go through an RFC process". Though, feel free to make an RFC for this if you feel like it, I won't.

Btw, I propose another related RFC topic: "an official policy on what to do when somebody sneakily reverts (with sneakily defined as: committing without making a PR and/or without mentioning the original author those changes got reverted) something you find useful, but then gets silent after you laid out your arguments against the revert". Not to blame or point fingers at anyone, I agree that the outlined situation is awkward. Hence, lets make an RFC!

In all seriousness, I think Nixpkgs should forbid committing without making a PR and the `git-blame` mention bot.
