From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ethminer: init at 0.18.0-rc.0
Date: Tue, 19 Feb 2019 21:25:15 +0000
Message-ID: <55422.rc258236048@nixpkgs.nixlore.dev>
In-Reply-To: <55422.patch.3325773754f8@nixpkgs.nixlore.dev>
References: <55422@nixpkgs.nixlore.dev> <55422.patch.3325773754f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55422#discussion_r258236048
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ethminer.nix b/nixos/modules/services/misc/ethminer.nix
> @@ -0,0 +1,109 @@
> [...]
> +    systemd.services.ethminer = {
> +      path = [ pkgs.cudatoolkit ];
> +      description = "ethminer ethereum mining service";
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +        DynamicUser = true;
> +        ExecStartPost = "+${pkgs.linuxPackages.nvidia_x11.bin}/bin/nvidia-smi -pl ${toString cfg.power}";

please use `config.boot.kernelPackages` instead of `pkgs.linuxPackages`. This will automatically use a version built with the right kernel.
