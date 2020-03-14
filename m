From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kvmgt: udev rules + fix module initialisation
Date: Sat, 14 Mar 2020 05:57:17 +0000
Message-ID: <82468.rc392560234@nixpkgs.nixlore.dev>
In-Reply-To: <82468.patch.505d241ee390@nixpkgs.nixlore.dev>
References: <82468@nixpkgs.nixlore.dev> <82468.patch.505d241ee390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82468#discussion_r392560234
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/kvmgt.nix b/nixos/modules/virtualisation/kvmgt.nix
> @@ -50,10 +49,7 @@ in {
>      };
>  
>      boot.kernelModules = [ "kvmgt" ];
> -
> -    boot.extraModprobeConfig = ''
> -      options i915 enable_gvt=1
> -    '';
> +    boot.kernelParams = [ "i915.enable_gvt=1" ];

> Also moved the kernel option to modprobe configuration - this is somewhat controversial, my reasoning is that options for modules should be there to avoid command line bloat and be a single source of truth.

@abbradar via #64425
