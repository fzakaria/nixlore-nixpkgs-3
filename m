From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rename iso_graphical to iso_plasma5
Date: Tue, 20 Aug 2019 03:07:44 +0000
Message-ID: <66640.c522834266@nixpkgs.nixlore.dev>
In-Reply-To: <66640@nixpkgs.nixlore.dev>
References: <66640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66640#issuecomment-522834266
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A random though that occurred: using a graphical iso (or session) should pre-seed the configuration.nix with the configuration for that DE. This would add value to having the additional DE, as this allows the end-user to test the DE, and have a reasonable assumption that once it is installed it will run as it did with the installer media.

That's an excellent idea, and intuitive.

And it looks like there might be a way put this together because of https://github.com/NixOS/nixpkgs/commit/810388afd21154aa99c3bdabd7bc2fe04150ed92. Or at least clear how to add this.

You'd have a configuration seed/switch for
* iso_minimal
* iso_graphical_plasma5
* iso_graphical_gnome3
* sd_image?

A followup to definitely consider.
