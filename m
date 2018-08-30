From: "imuli" <imuli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: set broadcast address
Date: Thu, 30 Aug 2018 11:01:17 +0000
Message-ID: <45003.rc213988351@nixpkgs.nixlore.dev>
In-Reply-To: <45003.rc212261639@nixpkgs.nixlore.dev>
References: <45003@nixpkgs.nixlore.dev> <45003.rc212261639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45003#discussion_r213988351
X-GitHub-Login: imuli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-systemd.nix b/nixos/modules/tasks/network-interfaces-systemd.nix
> @@ -83,8 +83,11 @@ in
> [...]
>            DHCP = mkForce (dhcpStr
>              (if i.useDHCP != null then i.useDHCP else cfg.useDHCP && interfaceIps i == [ ]));
> -          address = flip map (interfaceIps i)
> -            (ip: "${ip.address}/${toString ip.prefixLength}");
> +          addresses = flip map (interfaceIps i)
> +            (ip: { addressConfig = {
> +              Address = "${ip.address}/${toString ip.prefixLength}";
> +              Broadcast = mkIf (ip ? "broadcast" && ip.broadcast != null) ip.broadcast;

Yeah, it's needed to distinguish IPv6 entries from IPv4 entries, similarly to the one in the scripted implementation that fpletz references below.
