From: "wirew0rm" <wirew0rm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNU radio 3.8 update meta issue
Date: Sun, 29 Mar 2020 19:26:01 +0000
Message-ID: <82263.c605686687@nixpkgs.nixlore.dev>
In-Reply-To: <82263@nixpkgs.nixlore.dev>
References: <82263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82263#issuecomment-605686687
X-GitHub-Login: wirew0rm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also started experimenting with gnuradio 3.8 and had somehow missed this issue, great to see that more people are working on this.
I like the idea with the unwrapped package, being able to fix wrapper issues without recompiling sounds good.

Regarding enable/disable flags, If it is only about closure size maybe having separate outputs (or even separate derivations, but not sure if that's feasible with gnuradio's cmake) for core, gnu radio companion and the builtin plugins might be better, because it would only need one build and users/dependent applications would still only get what they need.
Maybe this could also help cleaning up the way the wrappers handle `PYTHONPATH`/switch to pythonWithPackages.

Another new feature in 3.8 is that the companion also can generate c++ code in addition to python code. I guess to support this, gnuradio would have to provide some stdenv to compile these gnuradio c++ files.
