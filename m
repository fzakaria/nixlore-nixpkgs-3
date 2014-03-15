From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: document why versionedDerivation should not be used
Date: Sat, 15 Mar 2014 21:42:42 +0000
Message-ID: <1957.c37738911@nixpkgs.nixlore.dev>
In-Reply-To: <1957@nixpkgs.nixlore.dev>
References: <1957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1957#issuecomment-37738911
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to admit that I don't consider ghc/gcc cases for versionedDerivation - because they are "long living" and more stable. I'd like to draw attention to two cases in which I used it: 1) cups: Its impossible for me to test all printers 2) rdesktop: while viric tested the 1.8.1 it was impossible for him to notice that it doesn't work when connecting to virtualbox because probably he only tested connecting to Windows machines.

In the PHP case the older version was dropped, then it got added again for a different architecture because later it was found that the newest version didn't work for whatever reason.

Thus even if maintainers or updaters take care there is some uncertainty.

In the cups case I didn't knew which version I needed - all I knew when starting was
- I should keep the "kown version sets" working because people might depend on it
- there have been at least two never versions I'd like to try.

And yes - I totally agree that the cups PR i proposed is a mess in the sense that the packages used by cups can no longer be picked up by all-packages.nix (eg installed/tested by -A) because some deep overriding happens (cupsPackages is a collection of related packages deeply overriding cups eg for gutenprint). While its more complex it allows to test different combinations to find out what works for your printer more easily.

I strongly vote against propagating one style for all cases. I'd vote for whatever gets the job done fastest because in the end nix(os) is only a tool to serve us humans.

There is yet another argument for "one file" - its git history being browsable easily.

I totally agree that versionedDerivation should only be used in simple cases (such as git version requiring preConfigure phase or different versions requiring some additional build inputs).

If there are big changes it does make sense to make a cut.

@shlevy: versionedDerivation is only a tool to allow multiple versions if you need them. This thread is not about discussing pro/cons of having multiple versions. If you have a look at the sample code my code always propagates a "default version" in the argument list {version ? "1.x"} for example.

AFAIK I remember that gentoo very often provides build recipes for many versions, too. Eg for dwn they have 20 different versions! This remark wants to to make you/me think about why gentoo ended up doing so because I totally agree that having less versions should mean less work/choosing/thinking/issues/combinations/failures/... - but why did they still end up doing it?

To sum up: Rather than saying "versionedDerivation" is bad I'd like to discuss when to avoid duplication in simple cases (such as cups/rdesktop) and how it should be done.
