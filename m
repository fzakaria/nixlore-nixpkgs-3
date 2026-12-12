From: "alfarelcynthesis" <alfarelcynthesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tauon: 14.0.0 -> 15.2.0, python3Packages.janome: init at 0.5.2
Date: Sat, 12 Dec 2026 18:47:16 +0000
Message-ID: <600440.c7657719232@nixpkgs.nixlore.dev>
In-Reply-To: <600440@nixpkgs.nixlore.dev>
References: <600440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600440#issuecomment-7657719232
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212184716.XsbrQaz9i0OXrMDERY1EoaDO1xnzrug-ipmdnInJKYw@z>

> `withTransliteration` would make sense if we had more than just jp<->romaji. I guess OpenCC does actually count as such? And it IIRC ships some rather hefty lookup tables too so gating them both behind the same flag might actually make sense?
>
> Tested the new functionality and confirmed it ~works (messes up some words here and there but that's not in scope for this PR anyway)

To be fair, it is more than that, which is part of the reason I disliked the name.
It should be able to do conversions down through kanji, hiragana, and katakana, as well as to romaji, afaict.

I'm currently testing whether removing opencc has any real effect on closure size.
Either way, I'll still keep the toggle name change, but if it doesn't have much effect I won't guard opencc behind it, I think.

Edit: Looks like it's only ~7.1MB. Not really enough to justify making anyone who actually wants it go looking for a toggle on a package, imo.
