From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Improve release-cross tests
Date: Wed, 04 Jan 2017 01:55:46 +0000
Message-ID: <21414.c270276805@nixpkgs.nixlore.dev>
In-Reply-To: <21414@nixpkgs.nixlore.dev>
References: <21414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21414#issuecomment-270276805
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From this PR:

> Converting to a string (drv path) before checking equality is probably a
> good idea lest there be some irrelevant pass-through debug attrs that
> cause false negatives.

Equality comparison of derivations seems to be special and different from equality comparison of a normal set.  When you make the changes necessary to get those tests to pass, it proves that a derivation with a `crossDrv` inside it (for `foosys` and `foolibc`) can be equal to a derivation without a `crossDrv`.  So I bet that debugging attributes also don't matter.
