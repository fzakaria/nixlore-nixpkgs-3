From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/xserver: Changed xrandrHeads to support corresponding monitor section configuration in Xorg
Date: Mon, 24 Apr 2017 07:37:07 +0000
Message-ID: <15353.rc112880875@nixpkgs.nixlore.dev>
In-Reply-To: <15353.patch.79e712822fcf@nixpkgs.nixlore.dev>
References: <15353@nixpkgs.nixlore.dev> <15353.patch.79e712822fcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15353#discussion_r112880875
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
> @@ -329,12 +351,27 @@ in
> [...]
> -        type = with types; listOf string;
> +        example = [ "HDMI-0" { output = "DVI-0"; primary = true; monitorConfig = ""; } ];
> +        type = with types; listOf (either
> +          str
> +          (submodule {
> +            options.output = str;
> +            options.primary = bool;
> +            options.monitorConfig = lines;

These are not valid (sub)module options. As your branch is pushable, I'll try to fix that and get it in regardless of whether we have proper module support for this (as noted by https://github.com/NixOS/nixpkgs/pull/13916#issuecomment-198709244) because I currently don't have time to work on addressing #14053.
