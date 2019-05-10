From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontforge: 20190317 -> 20190413
Date: Fri, 10 May 2019 06:44:38 +0000
Message-ID: <60537.c491176164@nixpkgs.nixlore.dev>
In-Reply-To: <60537@nixpkgs.nixlore.dev>
References: <60537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60537#issuecomment-491176164
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>1) significant/observable in terms of actually different glyphs/etc, vs "noise"? (does diffoscope support fonts? :D)

As far as I know there are some Fontforge version fingerprints that seem to have been mostly cleaned out, and there are minor details in floating-point arithmetic operation order/settings which lead to floating-point noise.

>I'm not entirely sure about our policy to "build from source" for packages of fonts or themes (twemoji-color) -- are we wasting resources generating and storing data that's not what upstream intended nor what our users expect?

I think it is close enough in practice, and knowing that we have a toolchain to build from source is good — for many software project with official binary tarballs that are easy to patchelf the same question can be asked, after all.

>In summary: aren't we lying re;marking these FO, and can we do better than that? This sort of thing blocks font upgrade all the time, for example this came up recently and basically stalled our update of the font: https://github.com/NixOS/nixpkgs/pull/57604 .

Marking as FO allows to keep the same compiled fonts across stdenv bumps, but creates issues across Fontforge bumps. Not sure what is the proper solution here.
