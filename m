From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch causes my gnome wayland session to restart
Date: Wed, 23 Oct 2019 21:34:55 +0000
Message-ID: <71818.c545646409@nixpkgs.nixlore.dev>
In-Reply-To: <71818@nixpkgs.nixlore.dev>
References: <71818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71818#issuecomment-545646409
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm fairly certain this is a general issue with `nixos-rebuild switch` unfortunately, see eg. https://github.com/NixOS/nixpkgs/issues/40218 where it happens with i3 and slim. My hunch is also that there are certain system upgrades which forces a service to restart which shouldn't, while others work fine by not touching these.

This is obviously not ideal, and we do have some guards in place to prevent it (eg. the display-manager is asked not to restart on changes IIRC), but I think this one requires some more digging to fix entirely :(

@glasserc if you're on nixos-unstable you might've hit some breakage that made any nixos-rebuild switch crash gnome/GDM, this should be fixed now fortunately.
