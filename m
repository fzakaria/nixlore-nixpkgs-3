From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontforge: 20190317 -> 20190413
Date: Fri, 10 May 2019 03:14:53 +0000
Message-ID: <60537.c491140568@nixpkgs.nixlore.dev>
In-Reply-To: <60537@nixpkgs.nixlore.dev>
References: <60537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60537#issuecomment-491140568
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we have any sense as to whether the differences are:

1) significant/observable in terms of actually different glyphs/etc, vs "noise"? (does diffoscope support fonts? :D)
2) reproducible for a given fontforge version?
3) assuming differences cause the fonts to behave/render differently, are these changes ... intended? desirable?

Thankfully I think (2) is mostly resolved by previous efforts, and probably would have caused enough breakage for occasional non-cache-using builders that we would've noticed by now.

Answering (1) is probably not too hard, but making sense of it enough for (3)... not sure how to tackle that.

I'm not entirely sure about our policy to "build from source" for packages of fonts or themes (twemoji-color) -- are we wasting resources generating and storing data that's not what upstream intended nor what our users expect?
Without going too much into it, I'm not against it at all but these sorts of things do seem different than programs for a few reasons... just wondering if this is the right approach, how we might make decisions about these changes, and so on.

I suppose most immediately we should try to at least informally identify which fonts are possibly changed, and hopefully other "generated" files that might similarly be a bit overstating their fixed-output-ness ;).  The most common example I can think of offhand would be themes, which commonly use imagemagick to render a variety of sizes or whatnot.  I don't think we ever mark them as FO, but I'd have to check.

In summary: aren't we lying re;marking these FO, and can we do better than that? This sort of thing blocks font upgrade all the time, for example this came up recently and basically stalled our update of the font: https://github.com/NixOS/nixpkgs/pull/57604 .

(of course in the immediate future we can just fix the hashes.. if they aren't already....)
