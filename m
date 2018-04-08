From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Increase max group name length to 32 characters
Date: Sun, 08 Apr 2018 09:29:29 +0000
Message-ID: <38548.rc179941619@nixpkgs.nixlore.dev>
In-Reply-To: <38548.patch.fba5c7ca5dbf@nixpkgs.nixlore.dev>
References: <38548@nixpkgs.nixlore.dev> <38548.patch.fba5c7ca5dbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38548#discussion_r179941619
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -92,7 +92,7 @@ let
> 
>        group = mkOption {
>          type = types.str;
> -        apply = x: assert (builtins.stringLength x < 17 || abort "Group name '${x}' is longer than 16 characters which is not allowed!"); x;
> +        apply = x: assert (builtins.stringLength x < 32 || abort "Group name '${x}' is longer than 31 characters which is not allowed!"); x;

Nitpick: are you sure +-1 is correct here?  `--with-group-name-max-length=32` would feel like 32 characters is still OK, but I didn't verify that at all.
