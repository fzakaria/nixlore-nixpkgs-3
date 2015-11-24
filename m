From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus: fix dconf dependency
Date: Tue, 24 Nov 2015 09:08:06 +0000
Message-ID: <11108.c159202400@nixpkgs.nixlore.dev>
In-Reply-To: <11108@nixpkgs.nixlore.dev>
References: <11108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11108#issuecomment-159202400
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iyzsong dconf is the defacto backend for gsettings. If you don't have dconf, it's because you don't want dconf. And if you don't want dconf, you probably have some env variable that specify the backend with `GSETTINGS_BACKEND` in your system.

Propagating dconf in non-nixos is useless because dbus won't search in `~/.nix-profile`. So no I'd prefer not propagating this stuff. 

Also putting the propagation in ibus has the same effect of this nixos module, except it doesn't clutter the environment.

What I mean is: dconf is not necessary, hence must not be propagated by packages. Yet it's very simple for the user to just add it to the system that it's not worth cluttering the profiles further.

Probably you will never see dconf as a dependency of packages on any other distro.
