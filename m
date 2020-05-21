From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/scripted-networking: use udev to configure link MACAddress and MTUBytes
Date: Thu, 21 May 2020 08:05:47 +0000
Message-ID: <88032.rc428506814@nixpkgs.nixlore.dev>
In-Reply-To: <88032.rc427056442@nixpkgs.nixlore.dev>
References: <88032@nixpkgs.nixlore.dev> <88032.rc427056442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88032#discussion_r428506814
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
> @@ -54,7 +54,16 @@ let
>      };
>  
>    normalConfig = {
> -
> +    systemd.network.links = let
> +      createNetworkLink = i: nameValuePair "40-${i.name}" {
> +        matchConfig.OriginalName = i.name;

I kept mentioning `.link` files, as IMHO it's important to understand the concept, but I updated the last phrase to show a more actionable recommendation/alternative, which does link to the corresponding module option, PTAL.
