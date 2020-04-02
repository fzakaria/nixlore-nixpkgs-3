From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] installShellFiles: Enhance installShellCompletion
Date: Thu, 02 Apr 2020 21:57:13 +0000
Message-ID: <83630.c608112307@nixpkgs.nixlore.dev>
In-Reply-To: <83630@nixpkgs.nixlore.dev>
References: <83630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83630#issuecomment-608112307
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch I'd really love a test suite too, but I couldn't find any precedent for writing test suites on package setup hooks so I'm really not sure how to go about doing it. I did manually verify that `ffsend` still installs its completions correctly (which exercises the pre-existing functionality) and the second commit updates `psc-package` to use most of the new functionality.

> Maybe we can reduce the scope and just add the simplest subset of this PR first, instead of doing it all in one go?

I could remove stdin support, but that doesn't really save much. A more compelling argument for removing it is "why have 2 ways to do the same thing?", but I'm conflicted here because I feel like using stdin is perhaps more obvious to people than using `<(cmd)`. Still, perhaps the conceptual simplification is worth it.

FWIW I wrote this package setup hook in the first place (see #65211).
