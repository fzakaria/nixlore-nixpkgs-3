From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linux: enable support for iGVT-g VGPU
Date: Fri, 25 May 2018 18:23:11 +0000
Message-ID: <40242.rc190974238@nixpkgs.nixlore.dev>
In-Reply-To: <40242.patch.a3e239ac6233@nixpkgs.nixlore.dev>
References: <40242@nixpkgs.nixlore.dev> <40242.patch.a3e239ac6233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40242#discussion_r190974238
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/kvmgt.nix b/nixos/modules/virtualisation/kvmgt.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +let
> +  cfg = config.virtualisation.kvmgt;
> +  kernelPackages = config.boot.kernelPackages;
> +  vgpuOptions = {
> +    uuid = mkOption {
> +      type = types.string;
> +      description = "UUID of VGPU device.";

Probably add some info where to get this UUID, even if it can be randomly generated.
