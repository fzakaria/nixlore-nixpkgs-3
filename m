From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lilypond: allow building on Darwin
Date: Sun, 02 Feb 2020 20:24:51 +0000
Message-ID: <79040.c581173423@nixpkgs.nixlore.dev>
In-Reply-To: <79040@nixpkgs.nixlore.dev>
References: <79040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79040#issuecomment-581173423
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see. I can reproduce locally the failures with lilypond-unstable and lilypond-with-fonts. I think it would make sense to at least mark lilypond itself as not broken. I’ve changed the PR so that it unmarks lilypond as broken on Darwin but leaves lilypond-unstable marked broken.

It also makes sense to me to use lilypond, not lilypond-unstable, as the basis of lilypond-with-fonts on Darwin. I’m not sure what to do about openlilylib-fonts, though. It depends on lilypond, but it doesn’t actually *use* LilyPond—it just uses that derivation’s version number to construct its own paths. Does it make sense for openlilylib-fonts to be its own top-level package? It seems to me like it might make more sense bundled into lilypond-with-fonts.
