From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent Haskell updates broke several packages
Date: Wed, 15 Oct 2014 07:17:46 +0000
Message-ID: <4533.c59166822@nixpkgs.nixlore.dev>
In-Reply-To: <4533@nixpkgs.nixlore.dev>
References: <4533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4533#issuecomment-59166822
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jwiegley, could you please tell me the names of the packages that were broken? Then we can try to find a way to fix them.

Generally speaking, the two goals
1. have recent versions of all major Haskell packages and
2. all Haskell packages should compile

are contradictory. The 2.6.x version of `network` has been out there since Tue Sep 2 18:14:36 UTC 2014, i.e. for more than 1,5 months. Since 2.5.x and 2.6.x have incompatible APIs, many package authors don't bother supporting the old version: they update their packages to compile against 2.6.x and never look back. Now, in that situation, we _must_ switch to 2.6.x eventually, because network 2.5.x cannot compile many available updates. At the same time, the switch to 2.6.x breaks the packages of all those people who didn't update their libraries.

So what are we supposed to do? Forgo the available updates to keep a stable system or update at the cost of breaking packages that are sort-of unmaintained?

I try to keep as many packages building as possible, and getting those ~200 updates into `master` was a major effort for me, i.e. I worked on those commits several hours per day for the better part of a week. Even with all that effort spent, however, I cannot remedy the fundamental conflict of interest between a system that's up-to-date and a system that's stable. At some point, I just push whatever I have come up with and I rely on other people, like yourself, to help finding the best balance between those two contradictory goals.
