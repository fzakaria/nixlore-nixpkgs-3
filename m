From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix breaking changes to make-derivation
Date: Fri, 30 Nov 2018 02:12:56 +0000
Message-ID: <51183.c443065614@nixpkgs.nixlore.dev>
In-Reply-To: <51183@nixpkgs.nixlore.dev>
References: <51183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51183#issuecomment-443065614
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @Synthetica9 @dtzWill (and @Ericson2314 has already been pinged) whose changes have been reverted here, if I read correctly the blame.

Meta-point (I'm not familiar with the changes this PR makes, so this is not an opinion on these specific changes): I personally totally disagree with

> IMO make-derivation shouldn't ever change in what it accepts from release to release. There's too many places where this is used both internally and externally.

My reasons are simple:
 * Internal uses of make-derivation will be found by hydra and ZHF before the next release
 * External uses of make-derivation that use unstable should expect breakage (it's “unstable”, after all), and we've explicitly allowed ourselves to break backwards-compatibility between releases
 * If we don't allow ourselves to change it, then code sclerosis kicks in and there is no way to repay the technical debt we're accumulating in Nixpkgs.

Anyway, all that to say that a decision of “make-derivation should be stable even between releases” vs. “make-derivation can be backwards-compatibility-broken between releases” should be done via a RFC, once the RFC-process-update RFC will be done, so that all arguments in favor and against are exposed and the decision can be considered as chosen by the community as a whole.
