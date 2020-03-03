From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] connman: 1.37 -> 1.38
Date: Tue, 03 Mar 2020 10:25:53 +0000
Message-ID: <80812.c593876731@nixpkgs.nixlore.dev>
In-Reply-To: <80812@nixpkgs.nixlore.dev>
References: <80812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80812#issuecomment-593876731
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that all options that just translate to a --enable/disable-* configure flag, without additional logic like setting buildInputs, can be removed. It's not worth the added complexity, the user can always override configureFlags.

I'm not sure I agree. The reason behind my approach is that the --disable/ --enable flags are more explicit - we either require a certain feature or we don't, meaning we don't count on it's presence in `buildInputs` or a like to provide it's compilation. I got convinced that this is a good approach after: https://github.com/NixOS/nixpkgs/pull/79864#issuecomment-591089959.

In the current state of `configureFlags`, we use the same defaults as upstream, only it's easier to figure out which feature is enabled / disabled by default. Perhaps the only exception is `--enable-iwd` (which is disabled by default in upstream's `./configure`). This way, you don't have to download the tarball yourself and run `./configure --help` in order to view all available options and see which are enabled/disabled by default and _then_, compare it with what's in `connman.nix`.

> - removed use of lowPrio

I don't mind this change though :)

> I can't judge if the profiles connmanFull and connmanMinimal and all of the added package options are sensible. This needs feedback from other connman users.

I agree. I am a connman user myself and I can imagine myself using at least `connmanMinimal` - perhaps on an embedded device that doesn't need WiFi nor any other feature. As for `connmanFull`, I think there would always be someone out there who'd want all the bells and whistles this program can provide. That's just me though. I'm open to hear other opinions.

> Although we enable iwd, we don't have iwd in buildInputs. Is that correct?

Correct. The same goes for wpa_supplicant. It's evident that connman (in 1.37 as well) connects to both daemons via dbus. Hence, the user should choose which program he wishes to use as a wireless daemon and install it. Even Arch Linux puts them in `makedepends` and not `depends`.
