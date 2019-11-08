From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tinydns: port test to python
Date: Fri, 08 Nov 2019 20:21:55 +0000
Message-ID: <73059.rc344351719@nixpkgs.nixlore.dev>
In-Reply-To: <73059.patch.cbd9e9e01f89@nixpkgs.nixlore.dev>
References: <73059@nixpkgs.nixlore.dev> <73059.patch.cbd9e9e01f89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73059#discussion_r344351719
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tinydns.nix b/nixos/modules/services/networking/tinydns.nix
> @@ -37,6 +37,7 @@ with lib;
>      systemd.services.tinydns = {
>        description = "djbdns tinydns server";
>        wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];

You should never use `network.target`: it's meant to be pulled in by services providing the network link/setup, like dhcpcd. Use `network-online.target` instead. See https://github.com/NixOS/nixpkgs/issues/50930#issuecomment-441775955
