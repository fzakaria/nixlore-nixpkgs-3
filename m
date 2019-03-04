From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ethminer: init at 0.18.0-rc.0
Date: Mon, 04 Mar 2019 20:40:55 +0000
Message-ID: <55422.rc262233463@nixpkgs.nixlore.dev>
In-Reply-To: <55422.patch.3325773754f8@nixpkgs.nixlore.dev>
References: <55422@nixpkgs.nixlore.dev> <55422.patch.3325773754f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55422#discussion_r262233463
X-GitHub-Login: infinisil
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

What does this do and why is it needed? Also this probably only works for nvidia GPU's, so shouldn't this be conditioned on that?

And you should use `getBin config.boot.kernelPackages.nvidia_x11` instead.
