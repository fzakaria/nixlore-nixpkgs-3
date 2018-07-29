From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: default `nix.useSandbox` to `true`.
Date: Sun, 29 Jul 2018 14:11:12 +0000
Message-ID: <44190.rc205975465@nixpkgs.nixlore.dev>
In-Reply-To: <44190.rc205974832@nixpkgs.nixlore.dev>
References: <44190@nixpkgs.nixlore.dev> <44190.rc205974832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44190#discussion_r205975465
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -127,7 +127,7 @@ in
>  
>        useSandbox = mkOption {
>          type = types.either types.bool (types.enum ["relaxed"]);
> -        default = false;
> +        default = true;
>          description = "
>            If set, Nix will perform builds in a sandboxed environment that it
>            will set up automatically for each build. This prevents impurities

Thanks! I updated the change.
