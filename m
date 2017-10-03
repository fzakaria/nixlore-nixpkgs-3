From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: amdgpu-pro update
Date: Tue, 03 Oct 2017 14:56:27 +0000
Message-ID: <29698.rc142426823@nixpkgs.nixlore.dev>
In-Reply-To: <29698.patch.5b2235b4164d@nixpkgs.nixlore.dev>
References: <29698@nixpkgs.nixlore.dev> <29698.patch.5b2235b4164d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29698#discussion_r142426823
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/amdgpu-pro.nix b/nixos/modules/hardware/video/amdgpu-pro.nix
> @@ -31,17 +35,25 @@ in
>  
>      boot.extraModulePackages = [ package ];
>  
> +    boot.kernelPackages =

@vcunat What do you think of this?  It feels wrong, but this kernel module requires linux 4.10 w/ `KALLSYMS_ALL=y`, and I couldn't find a precedent for influencing the kernel config.
