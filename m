From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: remove networking.networkmanager.dynamicHosts
Date: Fri, 18 Oct 2019 21:57:51 +0000
Message-ID: <71337.rc336690254@nixpkgs.nixlore.dev>
In-Reply-To: <71337.patch.ca6c91e39576@nixpkgs.nixlore.dev>
References: <71337@nixpkgs.nixlore.dev> <71337.patch.ca6c91e39576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71337#discussion_r336690254
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -338,55 +335,20 @@ in {
> [...]
> +    (mkRemovedOptionModule ["networking" "networkmanager" "dynamicHosts"] ''
> +      This option was removed because allowing (multiple) regular users to
> +      override host entries affecting the whole system opens up a huge attack
> +      vector. There seem to be very rare cases where this might be useful.
> +      Consider setting system-wide host entries using networking.hosts, provide
> +      them via the DNS server in your network, or use environment.etc
> +      to add a file into /etc/NetworkManager/dnsmasq.d reconfiguring hostsdir.
> +      '')

```suggestion
    '')
```
