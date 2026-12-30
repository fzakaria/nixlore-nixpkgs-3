From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: restore devenv and cachix as channel blockers
Date: Wed, 30 Dec 2026 22:31:18 +0000
Message-ID: <609195.c8236697181@nixpkgs.nixlore.dev>
In-Reply-To: <609195@nixpkgs.nixlore.dev>
References: <609195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609195#issuecomment-8236697181
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230223118.txfcJhExZYehqVLr4pn--ZDq8XsmxIgIWzeOB9fy5pQ@z>

> 1. does not ship a broken package part of release channel that is considered important

I agree and that's what we already have. I don't think your product deserves this level of importance, no offense. I'm sure for lots of people `devenv` is important, but for many others it's completely irrelevant. It's simply not what I would describe as "necessary" to the extent that it blocks channel advancement.

EDIT: Okay I really don't want to sound like a prick here, so maybe I'll offer more context.

I respect the work you're doing and I respect the commitment of quality you have to your users to ensure that your product works for them. I think we absolutely should have better infrastructure to make resolving broken packages a bit more discoverable. Right now, the best hope we have is _someone else_ reporting the build failure and pinging the maintainers. Ideally, we'd have an automated system that could make this work faster, giving maintainers an earlier heads-up that something needs their attention.

Something cool about Nixpkgs that you're never gonna see somewhere else is the easy rollback of broken packages. If a devenv user updates and realizes it doesn't work, it takes literally the same amount of time to revert their channel advancement/flake update as it did to initially do them. Suddenly they have no more broken devenv.

With that being said, while I respect your commitment to pushing a working product, I simply don't believe arbitrary packages have any business blocking channel advancement. You might disagree and again, perhaps there is some wiggle room to discuss what packages are "important" enough to block channel advancement, but I'm not sure I see a case for devenv here. It's important to some, it's invisible to others. Maybe those of us who don't use it are missing out. Who knows. I still don't see a strong reason for why devenv gets special treatment to be a blocker when it fails to build.
