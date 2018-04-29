From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnunet: create switch for package.
Date: Sun, 29 Apr 2018 19:02:22 +0000
Message-ID: <39681.rc184891789@nixpkgs.nixlore.dev>
In-Reply-To: <39681.rc184891631@nixpkgs.nixlore.dev>
References: <39681@nixpkgs.nixlore.dev> <39681.rc184891631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39681#discussion_r184891789
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/gnunet.nix b/nixos/modules/services/networking/gnunet.nix
> @@ -130,16 +136,16 @@ in
> [...]
> +    environment.systemPackages = [ config.services.gnunet.package ];
>  
>      systemd.services.gnunet = {
>        description = "GNUnet";
>        after = [ "network.target" ];
>        wantedBy = [ "multi-user.target" ];
> -      path = [ pkgs.gnunet pkgs.miniupnpc ];
> +      path = [ config.services.gnunet.package pkgs.miniupnpc ];

@viric put it there to get upnp working. https://github.com/NixOS/nixpkgs/commit/4f71bce69150bdea42a9374663e1eaaa5a40b7fe
