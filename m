From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNU radio 3.8 update meta issue
Date: Tue, 31 Mar 2020 15:51:35 +0000
Message-ID: <82263.c606714507@nixpkgs.nixlore.dev>
In-Reply-To: <82263@nixpkgs.nixlore.dev>
References: <82263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82263#issuecomment-606714507
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also started experimenting with gnuradio 3.8 and had somehow missed this issue, great to see that more people are working on this.

Good to have you with us @wirew0rm :).

> I like the idea with the unwrapped package, being able to fix wrapper issues without recompiling sounds good.
> [...]
> Another new feature in 3.8 is that the companion also can generate c++ code in addition to python code. I guess to support this, gnuradio would have to provide some stdenv to compile these gnuradio c++ files.

Another improvement wrapping can introduce is to allow users to add their own packages to the wrapper so their `gnuradio` will include `stdenv` or whatever a user may wish to add to the environment GNUradio sees.

> Regarding enable/disable flags, If it is only about closure size maybe having separate outputs (or even separate derivations, but not sure if that's feasible with gnuradio's cmake) for core, gnu radio companion and the builtin plugins might be better, because it would only need one build and users/dependent applications would still only get what they need.

I have had once experienced issues with splitting outputs of packages using cmake which provide both development files needed for other packages. I think that having build flavors will be enough but once PRs will start flooding I'd be glad if anyone will test splitting. The main issue not taken care by split outputs in my view is the closure size increase of dependencies - all of the python libraries needed for the GUI will be downloaded no matter what output is used.
