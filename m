From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] modex: add modex analysis tool package
Date: Fri, 20 Oct 2017 23:13:03 +0000
Message-ID: <30571.c338342818@nixpkgs.nixlore.dev>
In-Reply-To: <30571@nixpkgs.nixlore.dev>
References: <30571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30571#issuecomment-338342818
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kquick From https://nixos.org/nixpkgs/manual/#sec-meta-license, for `stdenv.lib.licenses.free` , it says:

> Catch-all for free software licenses not listed above.

"free software" refers to "the four essential freedoms" listed here: https://www.gnu.org/philosophy/free-sw.en.html. The important thing to realize, and this is confusing, is that "free software" isn't actually referring to gratis software, software that you don't have to pay money for. Whether or not it's gratis is irrelevant to whether it is "free software".

Freedom 0 there says:

> The freedom to run the program as you wish, for any purpose.

But the copyright header here says "This software is for educational purposes only.". I'm not a lawyer but that seems to suggest you may only use this software for educational purposes, so it's *nonfree* because it doesn't comply with freedom 0.

The term "free software" is almost synonymous with "open source", even though open source has its own separate definition: https://opensource.org/osd-annotated. So if something is not open source, it's also most likely not free software. I mention this because the first criteria listed here:

> 1. Free Redistribution
>
>     The license shall not restrict any party from selling or giving away the software [...]

makes it quite obvious that modex is not open source, because it doesn't allow to sell the software (the requirement that "no monies are exchanged" when distributing). Free software requires this through freedom 0 as well, but it's vague and not as explicit, so it's harder to explain. :woman_shrugging: 

So for the above reasons, I recommend setting the license to `unfreeRedistributable`, because from the nixpkgs manual, although it's unfree, it still means we can redistribute it through the nixpkgs channel, as long as we don't charge money for it. Or at the very least, set `meta.license.free` to `false`.

Otherwise if you disagree with me, of course feel free to tell me why. The situation seems pretty clear to me though, but it's possible I may have overlooked things.
