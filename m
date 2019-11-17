From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: include systemd power management
Date: Sun, 17 Nov 2019 13:57:59 +0000
Message-ID: <73530.rc347138106@nixpkgs.nixlore.dev>
In-Reply-To: <73530.patch.9a269f555a64@nixpkgs.nixlore.dev>
References: <73530@nixpkgs.nixlore.dev> <73530.patch.9a269f555a64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73530#discussion_r347138106
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -180,6 +189,25 @@ in
> [...]
> +
> +        path = with pkgs; [ coreutils nvidia_x11.bin ];
> +        serviceConfig = {
> +          Type = "oneshot";
> +        };
> +
> +        script = ''
> +          logger -t ${type} -s "nvidia-${type}.service"

systemd should automatically log when it's enabling services. You should be able to just put the `nvidia-sleep.sh` call into `serviceConfig.ExecStart`.
