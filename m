From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3 loses contents of "default" profile
Date: Sun, 14 Oct 2018 04:16:56 +0000
Message-ID: <48255.c429595272@nixpkgs.nixlore.dev>
In-Reply-To: <48255@nixpkgs.nixlore.dev>
References: <48255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48255#issuecomment-429595272
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I think I've figured things out somewhat. Reverting #45784 does indeed fix the issue. Using lightdm also avoids it.

The main ingredients:
- GDM imports a base environment for the user from systemd (ie. `systemctl --user show-environment`)
- If an variable taken from systemd is already set in GDM's environment it won't take effect. Which is the case for PATH.
- Gnome sessions exports its environment to systemd
- ssh/console log in persists the systemd --user process

So logging into a gnome session will populate the systemd user environment including `__NIXOS_SET_ENVIRONMENT_DONE=1`. Logging out of the gnome session while the same user is logged in with eg. ssh won't clear the systemd environment. Launching a new session will then have a good environment, but GDM comes in and clobbers PATH making the bug manifest.

I'd say the main problem here is GDM clobbering PATH.
