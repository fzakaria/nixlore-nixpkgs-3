From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3 loses contents of "default" profile
Date: Mon, 15 Oct 2018 08:18:18 +0000
Message-ID: <48255.c429750590@nixpkgs.nixlore.dev>
In-Reply-To: <48255@nixpkgs.nixlore.dev>
References: <48255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48255#issuecomment-429750590
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The easiest fix might be to patch gdm to reset `__NIXOS_SET_ENVIRONMENT_DONE` when setting up the base environment for a new session. This has the benefit of redoing the environment in case the system have been rebuilt compared to eg. just fixing PATH. (I have a working patch for this).

An alternative would be to run `/etc/set-environment` manually in `xsession-wrapper`, but that will just force us to patch `gnome-session` when adding wayland support, so I don't quite see the point.

Reworking #45784 is possible, but might get kinda ugly. It would probably require us to force a reset of the environment when setting up login shells. That was the direction I took when making the shell environment fix in the first place, but the whole thing got quite complicated resulting the simpler fix.

Any preferences?
