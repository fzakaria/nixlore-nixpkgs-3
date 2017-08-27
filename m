From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Turn boot.kernelParams into an attribute set
Date: Sun, 27 Aug 2017 21:29:57 +0000
Message-ID: <28593.rc135421774@nixpkgs.nixlore.dev>
In-Reply-To: <28593.rc135407111@nixpkgs.nixlore.dev>
References: <28593@nixpkgs.nixlore.dev> <28593.rc135407111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28593#discussion_r135421774
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
> @@ -54,9 +54,76 @@ in
> [...]
> +    boot.kernelParamList = mkOption {
>        type = types.listOf types.str;
> -      default = [ ];
> -      description = "Parameters added to the kernel command line.";
> +      default = let
> +        enabled = filterAttrs (const (v: v != false)) config.boot.kernelParams;
> +        hasSpace = val: builtins.match ".* .*" val != null;
> +        mkStrVal = val: if hasSpace val then "\"${val}\"" else val;

Simply because it looks ugly in `dmesg`.
