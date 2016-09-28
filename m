From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add AMDGPU-PRO driver
Date: Wed, 28 Sep 2016 15:02:42 +0000
Message-ID: <18861.rc80938711@nixpkgs.nixlore.dev>
In-Reply-To: <18861.patch.3b4ce6245135@nixpkgs.nixlore.dev>
References: <18861@nixpkgs.nixlore.dev> <18861.patch.3b4ce6245135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18861#discussion_r80938711
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/amdgpu-pro/default.nix b/pkgs/os-specific/linux/amdgpu-pro/default.nix
> @@ -0,0 +1,146 @@
> [...]
> +
> +with stdenv.lib;
> +
> +let
> +
> +  kernelDir = if libsOnly then null else kernel.dev;
> +
> +  driverLink = "/run/opengl-driver" + optionalString stdenv.isi686 "-32";

It will be cleaner to have `inherit (mesa_noglu) driverLink;`.
