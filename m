From: "cklin" <cklin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchapt: fetching Debian-compatible packages
Date: Wed, 02 Nov 2016 05:30:35 +0000
Message-ID: <20072.c257776374@nixpkgs.nixlore.dev>
In-Reply-To: <20072@nixpkgs.nixlore.dev>
References: <20072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20072#issuecomment-257776374
X-GitHub-Login: cklin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi copumpkin - yes, "interesting and kind of scary" sounds about right.  It faces the same issues as discussed in NixOS/nix#520:
- Generating fixed-output-derivation without fixing the output hash,
- Breaking purity (and doing so in a way that is hard to control),
- Breaking the evaluation-vs-build phase distinction.

The first issue, I think, is adequately addressed by nix-prefetch-url.

For the second issue, we need to break purity to achieve nondeterminism, but there are opportunities to add a consistent method to the madness.  One possibility I have been considering is to make nondeterministic functions accept a trigger to control cache TTL as an optional argument, perhaps defaulting to triggerDefault:

```
triggerDefault = triggerDaily
triggerAlways = builtins.currentTime
triggerHourly = builtins.div triggerAlways 3600
triggerDaily = builtins.div triggerHourly 24
```

This approach allows other possibilities, e.g., having a special trigger that advances only when a user runs `nix-channel --update`.  Once all nondeterminism (where unavoidable) are controlled by triggers, then it is easier to exercise control (e.g., by changing `triggerDefault`).

I have thought a lot about the third issue, and I don't think there is a way to preserve the evaluation-vs-build phase distinction.  Well, not without changing the Nix language.  One possibility is to add a new language construct to wrap a derivation graph in a derivation, so that I can wrap all of fetchapt in a derivation and ensure that nothing happens during evaluation.  But I suspect that such a change may require significant changes to Nix's dynamic semantics, which I am not sure is written down anywhere.  (At least probably not in sufficient depth to explain how exactly readFile makes it possible to create dynamic derivation chains.  I am still surprised that the trick actually works.)

By the way, what is IFD?
