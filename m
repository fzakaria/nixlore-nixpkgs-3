From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installer: refactor
Date: Tue, 11 Sep 2018 21:04:23 +0000
Message-ID: <46510.c420425006@nixpkgs.nixlore.dev>
In-Reply-To: <46510@nixpkgs.nixlore.dev>
References: <46510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46510#issuecomment-420425006
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It adds kate to `environment.systemPackages` in `installation-cd-graphical-kde.nix` because that's an expected consistency to at least have a gui text editor.

We still default to using slim for a display manager, but it's disabled for `installation-cd-graphical-gnome.nix` because we default to gdm there. Prior to this it was enabling both gdm and slim which obviously didn't work.

There is a comment which I no longer know is true
> GDM doesn't start in virtual machines with ISO

Verification is needed if this is still a problem (git blame says 3 years ago).

The rest is just de-duplication by adding `installation-cd-graphical-base.nix` for the shared configs between gnome and kde.
