From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anki: upgrade to latest release
Date: Mon, 26 Oct 2020 14:13:40 +0000
Message-ID: <78449.c716573509@nixpkgs.nixlore.dev>
In-Reply-To: <78449@nixpkgs.nixlore.dev>
References: <78449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78449#issuecomment-716573509
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, we're a couple of days later so sunk cost fallacy lost a bit of its appeal :P 

I actually did make some progress:
 - src is prepared once and shared for intermediate packages, I think it's better than what was done reprepaing the sources everytime.
 - ankirspy properly builds within nix; https://github.com/martinetd/nixpkgs/blob/anki/pkgs/games/anki/rspy/default.nix

The last(?) hurdle I'm facing now is orjson, a dep of the pylib, that isn't packaged and pretty similar to rspy. I had (incorrectly) assumed it would be as easy as doing something similar for it but it requires rust nightly very strongly and I'm not too sure what to do with that -- I mean, as a separate repo it might be ok to fetch nixpkgs-mozilla and use rust nightly (it's just compiling a .so and throw rust away with the water so it wouldn't leave marks), but for upstream nixpkgs I don't think that'll fly.

(didn't look at the nodejs part but it can't be worse than rspy... hopefully, and @Atemu's repo has made a shot at it)

If we solve that all that's left would be to put the subpackages as input and build the qt program which probably will also have its share of troubles /sigh


Anyway, I probably have better things to do so I'll just leave this at it... If orjson magically gets in nixpkgs somehow or stops requiring nightly there'll still be time to reconsider :/

Good luck to whoever comes next :D
