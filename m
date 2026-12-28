From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/userborn: fix ordering cycle with a separate /var
Date: Mon, 28 Dec 2026 08:54:08 +0000
Message-ID: <591255.rc5072030068@nixpkgs.nixlore.dev>
In-Reply-To: <591255.rc5069245212@nixpkgs.nixlore.dev>
References: <591255@nixpkgs.nixlore.dev> <591255.rc5069245212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591255#discussion_r5072030068
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
> @@ -53,7 +53,7 @@ let
>          mkdir -p $out
>          userborn ${userbornConfigJson} $out
>        '';
> -  previousConfigPath = "/var/lib/userborn/previous-userborn.json";
> +  previousConfigPath = "${cfg.passwordFilesLocation}/previous-userborn.json";

While looking at this again, I realised that actually the only issue is the mount dep that systemd adds when we set `StateDirectory=`. So the simpler fix is to keep the file in /var/lib/userborn but just create that dir ourselves.
This works with var on a separate partition because we always set var to be `neededForBoot`, so unless someone does very weird things, this should always work fine.
