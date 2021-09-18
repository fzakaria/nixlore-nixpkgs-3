From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: provide nss modules globally instead of hacking them with nscd
Date: Sat, 18 Sep 2021 13:17:31 +0000
Message-ID: <55276.c922275365@nixpkgs.nixlore.dev>
In-Reply-To: <55276@nixpkgs.nixlore.dev>
References: <55276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55276#issuecomment-922275365
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A profile in the /nix/var/nix/profiles/system could be nicer as it might better to integrate with unprivileged nix on non-nixos systems. Maybe we should even do the same with opengl.

I don't think this applies to non-NixOS a lot - I'd assume we want to stick with the distros NSS modules and `nsswitch.conf` there, like we do with fontconfig, too.

I would find it very confusing if `nix-env -iA systemd` on non-NixOS would suddenly cause nix-built applications to use another NSS module.
