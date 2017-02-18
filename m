From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networking.bonds: add support for arbitrary driverOptions
Date: Sat, 18 Feb 2017 12:19:36 +0000
Message-ID: <22388.rc101892016@nixpkgs.nixlore.dev>
In-Reply-To: <22388.rc99231011@nixpkgs.nixlore.dev>
References: <22388@nixpkgs.nixlore.dev> <22388.rc99231011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22388#discussion_r101892016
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

This is not true, at least not using the scripted networking. This breaks bonding for me. Where do you merge the deprecated settings?
