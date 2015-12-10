From: "dlukes" <dlukes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kde5 plasma segfaults when using slim dm
Date: Thu, 10 Dec 2015 15:23:48 +0000
Message-ID: <11241.c163657130@nixpkgs.nixlore.dev>
In-Reply-To: <11241@nixpkgs.nixlore.dev>
References: <11241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11241#issuecomment-163657130
X-GitHub-Login: dlukes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whew, so I got lucky and actually traced this to an environment variable I put in my `.zprofile` way back when to prevent Emacs from crashing due to some GTK bug. So, as [per recommendation](https://xkcd.com/979/), "dear people of the future": if you want logging in via slim dm not to result in a segfault from KDE, don't put `export XLIB_SKIP_ARGB_VISUALS=1` into any file that is sourced on login :) (Other related variables might conceivably mess things up as well.)
