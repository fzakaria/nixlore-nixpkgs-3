From: "bradediger" <bradediger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] ruby: update 2.3 series to 2.3.1
Date: Tue, 03 May 2016 21:57:43 +0000
Message-ID: <15181.c216677230@nixpkgs.nixlore.dev>
In-Reply-To: <15181@nixpkgs.nixlore.dev>
References: <15181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15181#issuecomment-216677230
X-GitHub-Login: bradediger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm, I have completed my `nox-review`. The good news is I didn't find any obvious Ruby-related breakage. The bad news is I don't know the Nixpkgs infrastructure as well as I need to.

The following failures I had locally were also failing at Hydra as of my base 014d853f8cfe34a51ec5641691fcb97bf7c6d9a9 (eval [1265798](http://hydra.nixos.org/eval/1265798)), so I'm ignoring them:
- [`antimony`](http://hydra.nixos.org/build/35049298)
- [`firestr`](http://hydra.nixos.org/build/35049768)
- [`io`](http://hydra.nixos.org/build/35055371)
- [`musescore`](http://hydra.nixos.org/build/35051511)
- [`qgroundcontrol`](http://hydra.nixos.org/build/35050093)
- [`qt55.openbr`](http://hydra.nixos.org/build/35052873)
- [`qtbitcointrader`](http://hydra.nixos.org/build/35052480)
- [`sonic-visualiser`](http://hydra.nixos.org/build/35055176)
- [`synfigstudio`](http://hydra.nixos.org/build/35053038)

And I don't really know my way around Hydra, but I was not able to find any of these packages, which failed locally, in Hydra's `nixpkgs/trunk` jobset:
- `cb2bib`
- `eclipses.eclipse-sdk-44`
- `fritzing`
- `sigil`
- `signon`
- `texlive.combined.scheme-full`
- `webkitgtk212x`

I couldn't find any obvious reason in Nixpkgs that they would be excluded from the build. Can someone more knowledgeable enlighten me?
