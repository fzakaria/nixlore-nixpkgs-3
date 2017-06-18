From: "adamscott" <adamscott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm does not follow the xserver keymap attributes
Date: Sun, 18 Jun 2017 02:22:32 +0000
Message-ID: <14318.c309252380@nixpkgs.nixlore.dev>
In-Reply-To: <14318@nixpkgs.nixlore.dev>
References: <14318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14318#issuecomment-309252380
X-GitHub-Login: adamscott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. It could be.

But, as it is a hack more than anything, I'm hesitant to create it for every user who enables X11. Even if I copy/pasted the configuration section from `nixos/modules/services/x11/xserver.nix`, I don't know if it could clash or make things more unstable for other users/apps.

And I am new to Nix and NixOS, so I'm still learning best practices. One thing for sure, it would be better to store the created `.conf` to the nix store before linking it to `/etc/X11/xorg.conf.d/`.
