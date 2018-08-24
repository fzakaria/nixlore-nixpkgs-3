From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: deprecation, warnRenamed, release constants
Date: Fri, 24 Aug 2018 01:43:18 +0000
Message-ID: <19315.c415625357@nixpkgs.nixlore.dev>
In-Reply-To: <19315@nixpkgs.nixlore.dev>
References: <19315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19315#issuecomment-415625357
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's probably a bit late to get this together for 18.09, but I really think either this or something doing the same job is in need.

There were a couple sparks flying around lately with regards to deprecation of attributes;

We had a [chat about something similar recently on #nixos](https://logs.nix.samueldr.com/nixos/2018-08-15#1534370015-1534373738;). One main thing differed from your approach in the idea thrown around: instead of approaching the deprecation in two stages (deprecate, remove), add an additional step (pre-deprecate, deprecate, remove). The `pre-deprecation` step would allow through an opt-in configuration to get the warnings during the pre-deprecation period.

The three-step approach allows *users* not to worry with a deprecation warning stemming from some *tooling* they use. Imagine tool "A" using nix, and using the attribute `foo` which has just been deprecated for the next NixOS release cycle. The author of "A" may not be able to fix their tool in time with the release, and the now-deprecated option shows up in their user systems, somehow confusing them. Not the most amount of value for use inside nixpkgs, but probably much more for third-parties building solutions around nix and nixpkgs. (I know my users at `$client` would all let me know about a new deprecation warning!)

Let me know your thoughts about that additional step.

* * *

TLDR: 👍 want to see this or something doing the same job hit 19.03.
