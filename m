From: "imuli" <imuli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: set broadcast address
Date: Tue, 14 Aug 2018 13:04:03 +0000
Message-ID: <45003.rc209941992@nixpkgs.nixlore.dev>
In-Reply-To: <45003.rc209937323@nixpkgs.nixlore.dev>
References: <45003@nixpkgs.nixlore.dev> <45003.rc209937323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45003#discussion_r209941992
X-GitHub-Login: imuli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
> @@ -183,14 +183,15 @@ let
> [...]
> +                    brd = "${ip.broadcast}";
>                    in
>                    ''
> -                    echo "${cidr}" >> $state
> +                    echo "${cidr} ${brd}" >> $state
>                      echo -n "adding address ${cidr}... "
> -                    if out=$(ip addr add "${cidr}" dev "${i.name}" 2>&1); then
> +                    if out=$(ip addr add "${cidr}" brd "${brd}" dev "${i.name}" 2>&1); then

It [appears](https://www.freedesktop.org/software/systemd/man/systemd.network.html#Broadcast=) that the default there is "+", and there's no equivalent to "-". That entry also reminded me that IPv6 doesn't have network-specific broadcast addresses, just the various scoped multicast addresses, so removing the option on IPv6 would be preferable.
