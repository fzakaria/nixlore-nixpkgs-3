From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mozo (menu editor) does not work in MATE
Date: Fri, 11 Jan 2019 20:53:03 +0000
Message-ID: <53758.c453653118@nixpkgs.nixlore.dev>
In-Reply-To: <53758@nixpkgs.nixlore.dev>
References: <53758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53758#issuecomment-453653118
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've fixed this on my system with an overlay for mozo-1.21.0. I'm not sure how to make a pull request for something this, I'm also confused if I need both `wrapGAppsHook` (because it uses `gobject-introspection` now instead of a direct binding) and `wrapPython`. If someone wants to give me some guidance, I can make the pull request myself, but for the record, upgrading to mozo-1.21.0 (and switching from Python2 to Python3) would fix this.

Honestly none of the mate software in nixpkgs should be at `1.21` since that's a development release. That's why Debian has the older version.

And if you look at their [roadmap](https://wiki.mate-desktop.org/roadmap) the things they've completed so far is:

- mozo: move to GI package of mate-menus
- mate-menus: port to Python 3 and gobject-introspection

So this breakage makes sense because we're mixing a newer mate-menus.
