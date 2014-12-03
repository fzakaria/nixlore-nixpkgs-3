From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] New Fontconfig NixOS module, with fontconfig-ultimate
Date: Wed, 03 Dec 2014 13:37:09 +0000
Message-ID: <5194.c65407214@nixpkgs.nixlore.dev>
In-Reply-To: <5194@nixpkgs.nixlore.dev>
References: <5194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5194#issuecomment-65407214
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@madjar Are you running a desktop environment? This PR makes Fontconfig respect the user's settings in `$HOME/.config/fontconfig/{fonts.conf,conf.d}` by default. It could be the case that your DE is making user settings that are interfering. Could you try setting `fonts.fontconfig.includeUserConf = false`?

If that doesn't improve things, could you see if any combination of `fonts.fontconfig.hinting.style = "slight"` and/or `fonts.fontconfig.ultimate.rendering = pkgs.fontconfig-ultimate.rendering.ultimate-lighter` improves rendering?

I have tested on two displays, and I have found that this new default is _much_ better at 96 DPI or greater, but the same or slightly worse for lower DPI.
