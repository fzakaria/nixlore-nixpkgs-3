From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/50] gnuradio: 3.7.13.4 -> 3.7.14.0 & more
Date: Thu, 16 Apr 2020 08:43:37 +0000
Message-ID: <84401.c614505280@nixpkgs.nixlore.dev>
In-Reply-To: <84401@nixpkgs.nixlore.dev>
References: <84401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84401#issuecomment-614505280
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it feasible to join the common logic from 3.7.nix and 3.8.nix?

Very likely. Moreover, it should be possible to make all of the components-cmakeFlags-dependencies mechanism work better and in a more declarative manner. Perhaps similarly to [mpd](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/mpd/default.nix).

I wasn't as experienced in Nix expressions as I'm today (after working on #85103) when I wrote this PR, so I'll have to work on this further.

> There's now 7 derivations (+plugins attrset) x2 versions

It's not _that_ many :) the `unwrapped` derivations are used internally and not exported directly. See the list near the `inherit` in `all-packages.nix` to see which ones _are_ made available.

> I assume some of the different variations exist to get closure sizes down. Is it possible to move this into multiple outputs, like moving python, companion, qtgui, wxgui and utils into separate outputs?

@flokli you've managed to somewhat change [my mind](https://discourse.nixos.org/t/could-weve-implemented-multi-output-packages-better/6597) after seeing in https://github.com/NixOS/nixpkgs/pull/84663 that `buildInputs` are not necessarily referenced in _all_ outputs :) But I'm still not totally sure how I feel about this.

This is somewhat off topic for this PR but I think it's still appropriate: Generally, ever since I started contributing to Nixpkgs, it really frustrated me that you have to compile a whole derivation from scratch just because something is not working as you wish in the fixup phase where the outputs are split. I consider this a developer-experience issue of Nixpkgs it self, though I have absolutely no idea how to tackle it.

So to summarize my answer to your question, I'm not objected to split the outputs, but I'm not up to do it :/.

> IMHO, gnuradio should always point to the latest released version - we can add a release note entry and still provide gnuradio_3_7 as a fallback.

I agree, but I assume the release notes should be updated then? I'll take care of that once the whole PR is truly ready and more information will be required there.

-----

Besides that, just to note my self and anyone else, GNU Radio 3.8's wrapper is not ready yet. I've learned a lot about wrappers after working on https://github.com/NixOS/nixpkgs/pull/85103 so I should be able to fix GNU Radio's wrapping as well at some point.
