From: "G-071" <G-071@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireguard: unable to route all traffic through interface
Date: Mon, 08 Jun 2020 20:54:01 +0000
Message-ID: <51258.c640881021@nixpkgs.nixlore.dev>
In-Reply-To: <51258@nixpkgs.nixlore.dev>
References: <51258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51258#issuecomment-640881021
X-GitHub-Login: G-071
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have encountered the same issue when I was trying to connect my new NixOS setup to the same wireguard server my other devices are using.

Using ```ip route add <server_endpoint_ip> via <gateway_ip> dev <interface>``` I was able to route the ipv4 traffic over the server, however, routing ipv6 still did not work.

If anyone else reading this has the same issue: In the end, I found it a lot easier to use networking.wg-quick [see PR #53043 for details) instead of networking.wireguard. With it, everything mostly worked out-of-the-box without me having to add any routes manually. I had to change only a few things in my configuration.nix (for example rename ```ips``` to ```address``` for the interface configuration).

It would be really useful / awesome to have more information on how to set this up in the NixOS Wiki.
