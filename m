From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tinydns: port test to python
Date: Fri, 08 Nov 2019 22:17:26 +0000
Message-ID: <73059.rc344388569@nixpkgs.nixlore.dev>
In-Reply-To: <73059.rc344351719@nixpkgs.nixlore.dev>
References: <73059@nixpkgs.nixlore.dev> <73059.rc344351719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73059#discussion_r344388569
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tinydns.nix b/nixos/modules/services/networking/tinydns.nix
> @@ -37,6 +37,7 @@ with lib;
>      systemd.services.tinydns = {
>        description = "djbdns tinydns server";
>        wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];

We don't set `wants`, or make it `partOf` `network.target` - we only set an `after`.

Setting `After=network-online.target` would mean we wait with starting tinydns until there's a default route. This means if you're enabling tinydns on your laptop, you don't reach `multi-user.target` until you get an internet connection.

I don't think that's necessary, but tinydns needs to wait until there's a network interface available in the system, so setting `After=network.target` should be right. :confused:
