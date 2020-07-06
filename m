From: "dfordivam" <dfordivam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/virtualization: Options to add an extra disk in virtualbox VM
Date: Mon, 06 Jul 2020 06:47:11 +0000
Message-ID: <60246.rc450014778@nixpkgs.nixlore.dev>
In-Reply-To: <60246.rc449780477@nixpkgs.nixlore.dev>
References: <60246@nixpkgs.nixlore.dev> <60246.rc449780477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60246#discussion_r450014778
X-GitHub-Login: dfordivam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/virtualbox-image.nix b/nixos/modules/virtualisation/virtualbox-image.nix
> @@ -118,11 +165,18 @@ in {
> [...]
> -      fsType = "ext4";
> -    };
> +    fileSystems = { "/" = {
> +         device = "/dev/disk/by-label/nixos";
> +         autoResize = true;
> +         fsType = "ext4";
> +       };
> +    } // (if cfg.extraDisk == null then { } else

Fixed
