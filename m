From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/scripted-networking: use udev to configure link MACAddress and MTUBytes
Date: Tue, 19 May 2020 14:43:22 +0000
Message-ID: <88032.rc427359122@nixpkgs.nixlore.dev>
In-Reply-To: <88032.rc427056442@nixpkgs.nixlore.dev>
References: <88032@nixpkgs.nixlore.dev> <88032.rc427056442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88032#discussion_r427359122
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

`.link` files can only match by original interface names, mac adresses and other properties, not the name to be renamed to - It's probably not even defined how "[legacy udev rules](https://wiki.debian.org/NetworkInterfaceNames#THE_.22PERSISTENT_NAMES.22_SCHEME)" will work together with `.link` (and in what order they're executed)

Considering even debian encourages people to use `.link` files for doing these things, or to just use the predictable network interface names as they are, I'm inclined to add something like this to the release notes:

> Extra care needs to be taken in the presence of [legacy udev rules](https://wiki.debian.org/NetworkInterfaceNames#THE_.22PERSISTENT_NAMES.22_SCHEME) to rename interfaces, as MAC Address and MTU defined in these options can only match on the original link name. In such cases, you most likely want to write a [`.link`](https://www.freedesktop.org/software/systemd/man/systemd.link.html#) file by yourself.

Note this is only a problem with the non-networkd approach - in the case of networkd, MAC Address and MTU are set in the `[Link]` section of the `.network` file via networkd, after renaming happened. As we don't have networkd in scripted networking, we can't use the renamed network interfaces.
