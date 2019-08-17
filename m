From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xserver: add option to install custom xkb layouts
Date: Sat, 17 Aug 2019 08:07:47 +0000
Message-ID: <47764.c522215588@nixpkgs.nixlore.dev>
In-Reply-To: <47764@nixpkgs.nixlore.dev>
References: <47764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47764#issuecomment-522215588
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But this does not seem to work in gnome.

I'm not a gnome use so I've never tested this. What does `localectl` says? Is the layout selected?
You could also set `i18n.consoleUseXkbConfig = true;` and see if it works in the linux vt;

> When I build and log in gnome the new layout shows up as a language instead of a variant of a language layout.

This is intended: this options installs a layout by placing a new file in the xkb source tree.
To make a layout variant It would have to edit an existing xkb: It can be done but it's more complicated. Maybe in the future...

> Note that esrodk has no human-friendly name.. this might be the reason it has issues with gnome-control-center region settings.

The description should be in there... this maybe be a bug.
