From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: include systemd power management
Date: Mon, 21 Jun 2021 16:25:20 +0000
Message-ID: <73530.rc655532876@nixpkgs.nixlore.dev>
In-Reply-To: <73530.patch.9a269f555a64@nixpkgs.nixlore.dev>
References: <73530@nixpkgs.nixlore.dev> <73530.patch.9a269f555a64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73530#discussion_r655532876
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -226,31 +235,60 @@ in
> [...]
> +    systemd.services = let
> +      baseNvidiaService = state: {
> +        description = "NVIDIA system ${state} actions";
> +
> +        path = with pkgs; [ kbd ];
> +        serviceConfig = {
> +          Type = "oneshot";
> +          ExecStart = "${nvidia_x11.out}/bin/nvidia-sleep.sh '${state}'";

Broken with new driver due to conditional install (silent failure in package install process from this PR) if the script doesn't exist:

https://github.com/NixOS/nixpkgs/issues/127693
