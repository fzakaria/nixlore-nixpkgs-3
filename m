From: "kierdavis" <kierdavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ckb: Add option to restrict access to the devices to a particu...
Date: Mon, 22 Jan 2018 22:08:34 +0000
Message-ID: <34064.rc163083498@nixpkgs.nixlore.dev>
In-Reply-To: <34064.patch.6ecd930919a6@nixpkgs.nixlore.dev>
References: <34064@nixpkgs.nixlore.dev> <34064.patch.6ecd930919a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34064#discussion_r163083498
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/ckb.nix b/nixos/modules/hardware/ckb.nix
> @@ -10,6 +10,15 @@ in
>      options.hardware.ckb = {
>        enable = mkEnableOption "the Corsair keyboard/mouse driver";
>  
> +      gid = mkOption {
> +        type = types.nullOr types.str;

It appears that ckb-daemon only accepts actual GIDs and not group names, so please could we change the type of this option to `types.int` and update the example to reflect this?
