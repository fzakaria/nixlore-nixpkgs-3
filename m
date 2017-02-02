From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networking.bonds: add support for arbitrary driverOptions
Date: Thu, 02 Feb 2017 22:01:47 +0000
Message-ID: <22388.rc99231011@nixpkgs.nixlore.dev>
In-Reply-To: <22388.patch.d2130c5b529c@nixpkgs.nixlore.dev>
References: <22388@nixpkgs.nixlore.dev> <22388.patch.d2130c5b529c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22388#discussion_r99231011
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -565,6 +582,7 @@ in
>              example = 100;
>              type = types.nullOr types.int;
>              description = ''
> +              DEPRECATED, use `driverOptions`.

Instead of writing "DEPRECATED" in the description, I'd either pass down miimon/lacp_rate/mode/... to `driverOptions` in the definition or properly deprecate/remove it via [`rename.nix`](https://github.com/NixOS/nixpkgs/blob/9f334c2732e4d8606ccb09b14893aad5c37bb9da/nixos/modules/rename.nix).
