From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Mon, 22 Jun 2020 11:03:47 +0000
Message-ID: <88767.c647446589@nixpkgs.nixlore.dev>
In-Reply-To: <88767@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#issuecomment-647446589
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would probably need [#88767 (comment)](https://github.com/NixOS/nixpkgs/pull/88767#discussion_r443320432), and to add it `services.xserver.displayManager.sessionPackages`. I'm also feeling, it's possible the environment is inadaquate to run applications and be usable, and that's just because it doesn't have similar configs that a full out desktop manager module would have. It seems to be inspired the sway module https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/sway.nix, to be used like just a window manager, but that doesn't seem correct to me at all.

IIRC, there's quite some weird hacks one currently needs to do (`systemctl --user --wait import-environment` et al), see https://nixos.wiki/wiki/Sway one needs to do to all this working, and there should be some for wayland sessions in the module system, and some config examples (via VM tests) should really help with all that. 

Also see https://github.com/NixOS/nixpkgs/issues/89528#issuecomment-640011221 on that - but let's maybe move this to a separate issue.
