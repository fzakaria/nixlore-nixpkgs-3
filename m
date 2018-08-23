From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: set broadcast address
Date: Thu, 23 Aug 2018 10:38:33 +0000
Message-ID: <45003.rc212261518@nixpkgs.nixlore.dev>
In-Reply-To: <45003.patch.74633687703f@nixpkgs.nixlore.dev>
References: <45003@nixpkgs.nixlore.dev> <45003.patch.74633687703f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45003#discussion_r212261518
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
> @@ -183,14 +183,15 @@ let
>                  ${flip concatMapStrings ips (ip:
>                    let
>                      cidr = "${ip.address}/${toString ip.prefixLength}";
> +                    brd = if ip.broadcast == null then "+" else ip.broadcast;

I think this fails to evaluate for ipv6 because only ipv4 will have the broadcast attribute set to null by default.
