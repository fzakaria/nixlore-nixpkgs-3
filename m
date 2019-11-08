From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tinydns: port test to python
Date: Fri, 08 Nov 2019 23:36:13 +0000
Message-ID: <73059.rc344406556@nixpkgs.nixlore.dev>
In-Reply-To: <73059.rc344351719@nixpkgs.nixlore.dev>
References: <73059@nixpkgs.nixlore.dev> <73059.rc344351719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73059#discussion_r344406556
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

No worries!
