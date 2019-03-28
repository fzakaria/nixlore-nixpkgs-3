From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/digital-ocean-image: init
Date: Thu, 28 Mar 2019 22:20:10 +0000
Message-ID: <58464.rc270220754@nixpkgs.nixlore.dev>
In-Reply-To: <58464.patch.1b3f6f5facc5@nixpkgs.nixlore.dev>
References: <58464@nixpkgs.nixlore.dev> <58464.patch.1b3f6f5facc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58464#discussion_r270220754
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/digital-ocean-config.nix b/nixos/modules/virtualisation/digital-ocean-config.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +  boot.growPartition = true;
> +  boot.kernelParams = [ "console=ttyS0" "panic=1" "boot.panic_on_fail" ];
> +  boot.initrd.kernelModules = [ "virtio_scsi" ];
> +  boot.kernelModules = [ "virtio_pci" "virtio_net" ];
> +
> +  # password "nixos"
> +  users.users.nixos = {

On amazon image and Openstack NixOS images, the root account is used by default. If a user wants a `nixos` user, it is possible either to build a custom image or reconfigure a deployed image. So, would it be possible to remove this account?
