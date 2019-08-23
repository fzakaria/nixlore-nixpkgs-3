From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cleanup GNOME3 default applications
Date: Fri, 23 Aug 2019 21:06:40 +0000
Message-ID: <67310.c524462469@nixpkgs.nixlore.dev>
In-Reply-To: <67310@nixpkgs.nixlore.dev>
References: <67310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67310#issuecomment-524462469
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So after discussing briefly in irc, I guess we can implement profiles for
* gnome-world-packages
* gnome-games-packages

And the `gnome3` module will continue to bring in `core-utilities`, `core-shell`, and `core-os-services`. In the future we can split that up so we can use flashback without gnome3.
Then we can eliminate the lists in `gnome-3/default.nix` since that should be in the profiles where it's useful.

One thing I'm unclear on is how to organize the profiles, and do they have options to enable?
