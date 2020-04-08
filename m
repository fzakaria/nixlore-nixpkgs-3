From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Wed, 08 Apr 2020 02:56:39 +0000
Message-ID: <84122.rc405229664@nixpkgs.nixlore.dev>
In-Reply-To: <84122@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r405229664
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
> @@ -175,14 +171,15 @@ in
> [...]
>            assert !(sw.randomEncryption.enable && lib.hasPrefix "/dev/disk/by-label" sw.device);
> -          let realDevice' = escapeSystemdPath sw.realDevice;
> +          let
> +            realDevice' = escapeSystemdPath sw.realDevice;
>            in nameValuePair "mkswap-${sw.deviceName}"
> -          { description = "Initialisation of swap device ${sw.device}";
> +          {
> +            description = "Initialisation of swap device ${sw.device}";

Need to discuss more on how to approach this.
