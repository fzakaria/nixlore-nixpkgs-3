From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: introduce `config.pythonPackageOverrides` for proper overrides
Date: Sun, 13 May 2018 12:29:01 +0000
Message-ID: <40417.c388623304@nixpkgs.nixlore.dev>
In-Reply-To: <40417@nixpkgs.nixlore.dev>
References: <40417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40417#issuecomment-388623304
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think in general it would be good if we have a similar UI for the different package sets. But, before actually doing that I am of the opinion we should have a RFC about what this UI ought to be. And I think before that also an RFC to define the scope of `config` and overlays in Nixpkgs.

Regarding the implementation. I personally dislike using `config` because its impure. Yet at the same time I recognize the simplicity it can offer. However, should `config` be used, or overlays?

> TBH, now I feel like removing `pkgs` and moving `buildEnv` and `withPackages` `passthru`s from python derivations to `python-packages.nix` to make Python and Haskell infra match in usage completely in this regard (i.e., e.g. you would need to do `python2Packages.pythonWithPackages arg` instead of `python2.withPackages arg`).

At the time I added some of these attributes (`pkgs` and `withPackages`) to `python`, because I found it fits there better. But, in retrospect it might have indeed been easier to add them (`withPackages` and `buildEnv`) to the package set. With that in mind, I prefer not to make any more hasty changes.
