From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] deepin updates
Date: Wed, 03 Apr 2019 03:40:28 +0000
Message-ID: <58634.c479323514@nixpkgs.nixlore.dev>
In-Reply-To: <58634@nixpkgs.nixlore.dev>
References: <58634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58634#issuecomment-479323514
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Though I remember you discussing your `setupHook` and I was wondering if you had someone review it other than me?
> 
> Nobody else commented on it. Our prior conversation about it is here: [#52403 (review)](https://github.com/NixOS/nixpkgs/pull/52403#pullrequestreview-186149668)
> 
> Basically it defines two bash helper functions to ease finding and fixing file paths hard coded in the source code, and that does not adhere to the Nix store idea (i.e. `/usr/bin/deepin-terminal`). This seems to be one of the most boring activities in packaging deepin.
> 

Indeed, and a boring task in GNOME packaging as well :smile: 

And I think this is probably the best we can do ATM. Fixing the path to just be from the nix store is usually preferred.

Perhaps in the future we could communicate to them an initiative to just not hardcode paths to binaries.

> Maybe in the future they can become useful enough for packaging more software, and they could migrate to somewhere more general than the deepin meta package. And it would be nice if they could be accessible without having to add a dependency in nativeBuildInputs.

Right, hardcoded FHS paths are always a problem in nix so they could be useful outside deepin.
Though this is needed here because it's so numerous. I'd say patches like [this](https://github.com/NixOS/nixpkgs/blob/32767d139f28fd3c00d687c04ec406258f7341e7/pkgs/desktops/pantheon/desktop/wingpanel-indicators/datetime/calendar-exec.patch) would be much safer but it's not feasible here.
