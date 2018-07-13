From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lollypop-portal: init at 0.9.7
Date: Fri, 13 Jul 2018 14:17:56 +0000
Message-ID: <43447.c404846832@nixpkgs.nixlore.dev>
In-Reply-To: <43447@nixpkgs.nixlore.dev>
References: <43447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43447#issuecomment-404846832
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cocreature Thanks for your comments.

> It might make sense to make lollypop depend on this. Technically, it is not a required dependency but I am not sure if this is intended by upstream. At the very least a comment in the lollypop derivation might be useful since just not having menu items show up is somewhat confusing.

It is true that this isn't a required dependency because the author is responsible for the ubuntu packaging and it's not required there. Maybe I could improve the package descriptions also, since a `nix search lollypop` would yield both of these packages. IMHO the author doesn't make this very clear in the first place.

> You seem to have added kid3 and easytag to the PATH of lollypop-portal. I wonder if it might not be best to just have users install those packages if they want them especially given that lollypop supports more tag editors (see https://gitlab.gnome.org/World/lollypop/blob/master/lollypop/define.py#L24 but I think you could even configure an arbitrary editor).

kid3-cli needs to be in the path for you to set the cover and popularity.
So that would obviously belong in the lollypop-portal derivation default.
As for all the various tag editors, Perhaps we could utilize a nixos module for this configuration or options in the derivation(which are hard to discover).
