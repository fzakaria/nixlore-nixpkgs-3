From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging firefox extensions
Date: Wed, 27 Sep 2017 18:36:48 +0000
Message-ID: <15959.c332616077@nixpkgs.nixlore.dev>
In-Reply-To: <15959@nixpkgs.nixlore.dev>
References: <15959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15959#issuecomment-332616077
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this is an item on both SLNOS TODO and my own TODO I have a couple
of comments.

First, you have to have `firefoxWithPackages` for it to be useful (e.g.
for running both tor-browser and firefox).

Second, `tor-browser-bundle` expression indeed has a lot of hints, but
it cheats by just placing those xpis into the same output with the
browser. Meanwhile `firefoxWithPackages` needs to be able to run the
browser from one /nix/store place and to load xpis from another (unless
you're ok with recompiling `firefox` every time). It will probably just
work with some `buildEnv` hackery, but it might need some patching of
`firefox` (to make it consult env or something) since tor-browser
patches that part of firefox extensively ("bundle").

Anyway, SLNOS overlords welcome your efforts. It's also a high-priority
TODO item on my own list, so I will do it eventually (but I don't have
time for any serious nix work ATM), so feel free to ask for any help if
you wish to implement it.

I would start by packaging a single xpi and experimenting with firefox
to make it load it from /nix/store (with prefs, by merging them into a
single buildEnv, etc).
