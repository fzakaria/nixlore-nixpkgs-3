From: "nand0p" <nand0p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ethminer: init at 0.18.0-rc.0
Date: Fri, 08 Mar 2019 14:35:59 +0000
Message-ID: <55422.rc263797383@nixpkgs.nixlore.dev>
In-Reply-To: <55422.rc262233463@nixpkgs.nixlore.dev>
References: <55422@nixpkgs.nixlore.dev> <55422.rc262233463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55422#discussion_r263797383
X-GitHub-Login: nand0p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ethminer.nix b/nixos/modules/services/misc/ethminer.nix
> @@ -0,0 +1,114 @@
> [...]
> +      path = [ pkgs.cudatoolkit ];
> +      description = "ethminer ethereum mining service";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +
> +      serviceConfig = {
> +        DynamicUser = true;
> +        ExecStartPost = "+${config.boot.kernelPackages.nvidia_x11.bin}/bin/nvidia-smi -pl ${toString cfg.power}";

this throttles the power used by nvidia GPU's, as they do not need the default consumption to achieve full mining ability.  the limit does vary by nvidia model, and the default i set is for the 1070. This is only applicable to nvidia cards, so i will make that conditional.
