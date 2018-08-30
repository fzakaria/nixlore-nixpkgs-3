From: "imuli" <imuli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: set broadcast address
Date: Thu, 30 Aug 2018 10:57:08 +0000
Message-ID: <45003.rc213987291@nixpkgs.nixlore.dev>
In-Reply-To: <45003.rc213551068@nixpkgs.nixlore.dev>
References: <45003@nixpkgs.nixlore.dev> <45003.rc213551068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45003#discussion_r213987291
X-GitHub-Login: imuli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
> @@ -183,14 +183,15 @@ let
>                  ${flip concatMapStrings ips (ip:
>                    let
>                      cidr = "${ip.address}/${toString ip.prefixLength}";
> +                    brd = if ip ? broadcast then (if ip.broadcast == null then "brd +" else "brd ${ip.broadcast}") else "";

IPv6 doesn't have a assignable per-network broadcast address, so the option only exists in IPv4 address blocks.

It would be clearer to have a way to distinguish an `ip` that came from `ipv4.addresses` from the ones that came from `ipv6.addresses`, but as far as I can tell the only way to check that would be to test the type of `ip.prefixLength` or value of `ip.address` and that's more complicated and less clear.
