From: "amscto" <amscto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireguard: unable to route all traffic through interface
Date: Wed, 30 Dec 2020 13:23:31 +0000
Message-ID: <51258.c752593178@nixpkgs.nixlore.dev>
In-Reply-To: <51258@nixpkgs.nixlore.dev>
References: <51258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51258#issuecomment-752593178
X-GitHub-Login: amscto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @G-071 @NilsIrl I'm facing this issue myself. When you're describing this command to fix the issue:
>
> ```
> ip route add <server_endpoint_ip> via <gateway_ip> dev <interface>
> ```
>
> Is this run on the server or the client? Should the `server_endpoint_ip` be the public IP of the server or the tunnel endpoint?

The {server ip} as in my suggested update to the wiki https://nixos.wiki/index.php?title=Wireguard&type=revision&diff=5201&oldid=4777

endpoint = "{server ip}:51820"; # ToDo: route to endpoint not automatically configured https://wiki.archlinux.org/index.php/WireGuard#Loop_routing https://discourse.nixos.org/t/solved-minimal-firewall-setup-for-wireguard-client/7577
