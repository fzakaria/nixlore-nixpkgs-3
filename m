From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: General fixupPhase patchShebangs strategy is in conflict with OS X (and BSD flavor) for wrapped interpreter
Date: Tue, 31 Jul 2018 19:14:25 +0000
Message-ID: <2146.c409335670@nixpkgs.nixlore.dev>
In-Reply-To: <2146@nixpkgs.nixlore.dev>
References: <2146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2146#issuecomment-409335670
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anyone brave enough to suggest upstream linux increase shebang buffer from 128 to 256 bytes? :-)

Only if we can convince BSD people too!

I have been trying to figure out a solution for this. I have potential two solutions, neither one very ideal:

1. Rewrite makeWrapper to build a C program with all of the relevant information patched in.
2. Make patchShebangs prefix everything with ```#!/bin/sh -c``` instead of the actual path. May need some testing but I think /bin/sh works everywhere.
