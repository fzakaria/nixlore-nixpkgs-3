From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wireguard: change preStop to postStop, require network.target
Date: Fri, 24 Aug 2018 13:55:46 +0000
Message-ID: <45569.rc212635904@nixpkgs.nixlore.dev>
In-Reply-To: <45569.patch.f896e97341a6@nixpkgs.nixlore.dev>
References: <45569@nixpkgs.nixlore.dev> <45569.patch.f896e97341a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45569#discussion_r212635904
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -190,6 +190,7 @@ let
>      nameValuePair "wireguard-${name}"
>        {
>          description = "WireGuard Tunnel - ${name}";
> +        requires = [ "network.target" ];

`network-online.target` tries gives you connectivity guarantees.
