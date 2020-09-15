From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: clean up the useXFS option
Date: Tue, 15 Sep 2020 12:02:25 +0000
Message-ID: <86111.rc488610710@nixpkgs.nixlore.dev>
In-Reply-To: <86111.patch.c3be76580f0d@nixpkgs.nixlore.dev>
References: <86111@nixpkgs.nixlore.dev> <86111.patch.c3be76580f0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86111#discussion_r488610710
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
> @@ -481,11 +483,11 @@ in
> [...]
> -        # FIXME: what's the type of this option?
> -        default = false;
> +      fontPath = mkOption {
> +        type = types.nullOr types.str;
> +        default = null;
>          example = "unix/:7100";
> -        description = "Determines how to connect to the X Font Server.";
> +        description = "Set the X server FontPath.";

The meaning of `null` should be documented.
