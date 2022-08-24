From: "pmarreck" <pmarreck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SteamPlay Compatibility Tools: Proton-GE, Boxtron, Roberta, Luxtorpeda
Date: Wed, 24 Aug 2022 17:00:48 +0000
Message-ID: <73323.c1225993839@nixpkgs.nixlore.dev>
In-Reply-To: <73323@nixpkgs.nixlore.dev>
References: <73323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73323#issuecomment-1225993839
X-GitHub-Login: pmarreck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to @kira-bruneau 's tip about having to set the `STEAM_EXTRA_COMPAT_TOOLS_PATHS` environment variable in my config (for noobs: under `environment.variables`), my Steam on NixOS can finally see my Proton-GE, lol. Thanks!

One note, does it need to be an absolute path? (i.e., is it resolved at boot time, or after `$HOME` is set?) Ideally I'd like it to be relative to the logged-in user's home directory.

(Ah. I just realized that home-manager would basically solve this problem out of the box. Haven't set that up yet.)
(Or literally what @Shawn8901 just said, which I just noticed. Whoops.)

Maybe the same source code in nix that does all the magic when you simply set `programs.steam.enable = true` should also set this environment variable to `$HOME/.steam/root/compatibilitytools.d` for now? (Resolving $HOME in a declarative way that is not dependent on the logged-in user, perhaps by deferring evaluation until an interactive session (`sessionVariables`?) happens, would be tricky, I guess)

EDIT: Oooh, this is doable: https://nixos.wiki/wiki/Environment_variables
