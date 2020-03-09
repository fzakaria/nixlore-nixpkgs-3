From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia : added nvidia-persistenced
Date: Mon, 09 Mar 2020 07:59:46 +0000
Message-ID: <77054.rc389506033@nixpkgs.nixlore.dev>
In-Reply-To: <77054.patch.89a8a31bf36f@nixpkgs.nixlore.dev>
References: <77054@nixpkgs.nixlore.dev> <77054.patch.89a8a31bf36f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77054#discussion_r389506033
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -186,6 +195,18 @@ in
> [...]
> +    systemd.services."nvidia-persistenced" = mkIf nvidiaPersistencedEnabled {
> +      description = "NVIDIA Persistence Daemon";
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        Type = "forking";
> +        Restart = "always";
> +        PIDFile = "/var/run/nvidia-persistenced/nvidia-persistenced.pid";
> +        ExecStart = "${pkgs.linuxPackages.nvidia_x11.persistenced}/bin/nvidia-persistenced --verbose";

Change `pkgs.linuxPackages.nvidia_x11.persistenced` to `nvidia_x11.persistenced`.
