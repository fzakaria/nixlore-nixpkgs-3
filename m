From: "Rakesh4G" <Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia : added nvidia-persistenced
Date: Mon, 09 Mar 2020 08:39:00 +0000
Message-ID: <77054.rc389520485@nixpkgs.nixlore.dev>
In-Reply-To: <77054.rc389506033@nixpkgs.nixlore.dev>
References: <77054@nixpkgs.nixlore.dev> <77054.rc389506033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77054#discussion_r389520485
X-GitHub-Login: Rakesh4G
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

ok.
