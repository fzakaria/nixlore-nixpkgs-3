From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kvmgt module: add restart on failure
Date: Fri, 19 Oct 2018 07:45:19 +0000
Message-ID: <48640.rc226558585@nixpkgs.nixlore.dev>
In-Reply-To: <48640.rc226558404@nixpkgs.nixlore.dev>
References: <48640@nixpkgs.nixlore.dev> <48640.rc226558404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48640#discussion_r226558585
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/kvmgt.nix b/nixos/modules/virtualisation/kvmgt.nix
> @@ -50,11 +50,17 @@ in {
> [...]
>          description = "KVMGT VGPU ${name}";
>          serviceConfig = {
> -          Type = "oneshot";
> +          Type = "forking";
>            RemainAfterExit = true;
> +          Restart = "on-failure";
> +          RestartSec = 5;
>            ExecStart = "${pkgs.runtimeShell} -c 'echo ${value.uuid} > /sys/bus/pci/devices/${cfg.device}/mdev_supported_types/${name}/create'";

It is also possible to make udev starting this service.
