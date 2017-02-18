From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networking.bonds: add support for arbitrary driverOptions
Date: Sat, 18 Feb 2017 12:24:04 +0000
Message-ID: <22388.rc101892075@nixpkgs.nixlore.dev>
In-Reply-To: <22388.rc99231011@nixpkgs.nixlore.dev>
References: <22388@nixpkgs.nixlore.dev> <22388.rc99231011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22388#discussion_r101892075
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -565,6 +582,7 @@ in
>              example = 100;
>              type = types.nullOr types.int;
>              description = ''
> +              DEPRECATED, use `driverOptions`.

So we have a LACP bond that is configured with the deprecated options but after this change came up with balance-rr instead. Which broke its networking. :disappointed:

This should either trigger an error or merging should work. As this breaks peoples' setups I'm inclined to revert this for now.

:+1: on the change, though.
