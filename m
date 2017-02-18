From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networking.bonds: add support for arbitrary driverOptions
Date: Sat, 18 Feb 2017 14:26:53 +0000
Message-ID: <22388.rc101894008@nixpkgs.nixlore.dev>
In-Reply-To: <22388.rc99231011@nixpkgs.nixlore.dev>
References: <22388@nixpkgs.nixlore.dev> <22388.rc99231011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22388#discussion_r101894008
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

Okay, after trying to reproduce this: This problem only applies to networkd. Investigating.
