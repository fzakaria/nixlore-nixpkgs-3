From: "imuli" <imuli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: set broadcast address
Date: Thu, 23 Aug 2018 11:53:17 +0000
Message-ID: <45003.rc212279267@nixpkgs.nixlore.dev>
In-Reply-To: <45003.rc212261518@nixpkgs.nixlore.dev>
References: <45003@nixpkgs.nixlore.dev> <45003.rc212261518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45003#discussion_r212279267
X-GitHub-Login: imuli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
> @@ -183,14 +183,15 @@ let
>                  ${flip concatMapStrings ips (ip:
>                    let
>                      cidr = "${ip.address}/${toString ip.prefixLength}";
> +                    brd = if ip.broadcast == null then "+" else ip.broadcast;

Gah. Only tested the systemd one with IPv6.
