From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] softether: 4.18 -> 4.20
Date: Mon, 02 Oct 2017 14:12:51 +0000
Message-ID: <29781.rc142149669@nixpkgs.nixlore.dev>
In-Reply-To: <29781.patch.7e4e2667ae95@nixpkgs.nixlore.dev>
References: <29781@nixpkgs.nixlore.dev> <29781.patch.7e4e2667ae95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29781#discussion_r142149669
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/softether.nix b/nixos/modules/services/networking/softether.nix
> @@ -104,17 +113,17 @@ in
> [...]
>        systemd.services.vpnbridge = {
>          description = "SoftEther VPN Bridge";
> -        after = [ "softether-init.service" "network.target" ];
> -        wants = [ "softether-init.service" ];
> -        wantedBy = [ "multi-user.target" ];
> +        after = [ "softether-init.service" ];
> +        requires = [ "softether-init.service" ];
> +        wantedBy = [ "network-interfaces.target" ];

Replace `network-interfaces.target` with `network.target`: #18491
Please confirm that it works as you expect afterwards.
