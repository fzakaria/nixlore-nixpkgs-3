From: "amscto" <amscto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireguard: unable to route all traffic through interface
Date: Wed, 30 Dec 2020 13:37:55 +0000
Message-ID: <51258.c752612758@nixpkgs.nixlore.dev>
In-Reply-To: <51258@nixpkgs.nixlore.dev>
References: <51258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51258#issuecomment-752612758
X-GitHub-Login: amscto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is this run on the server or the client?
>
> client
>
> > Should the server_endpoint_ip be the public IP of the server or the tunnel endpoint?
>
> `server_endpoint_ip`: the public IP of the server
> `gateway_ip`: the ip of your router
> `interface`: the physical interface, e.g. `wlp3s0`
>
> PS: I just realised that `dev <interface>` is optional and would personally recommend to not specify it.

Should the endpoint route be added by https://github.com/NixOS/nixpkgs/blob/nixos-20.09/nixos/modules/services/networking/wireguard.nix

For my part I will test the use of networking.wg-quick.interfaces instead of networking.wireguard.interfaces for configuring my client and report back if that worksforme.
