From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmware: move from services to virtualisation and add support for paravirtual controller
Date: Thu, 31 Jan 2019 01:50:20 +0000
Message-ID: <54917.rc252509813@nixpkgs.nixlore.dev>
In-Reply-To: <54917.rc252295868@nixpkgs.nixlore.dev>
References: <54917@nixpkgs.nixlore.dev> <54917.rc252295868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54917#discussion_r252509813
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/vmware-guest.nix b/nixos/modules/virtualisation/vmware-guest.nix
> @@ -25,6 +23,8 @@ in
>        message = "VMWare guest is not currently supported on ${pkgs.stdenv.system}";
>      } ];
>  
> +    boot.initrd.kernelModules = [ "vmw_pvscsi" ];

@peterhoeg without having explicitly enabled vmw_pvscsi anywhere in my configuration.nix I see this module is loaded:

$ lsmod | grep vmw_pvscsi
vmw_pvscsi             28672  3
scsi_mod              225280  4 vmw_pvscsi,sd_mod,libata,sr_mod

What is the impact on a vmware client running NixOS that doesn't have this enabled? What is the impact if it is enabled?

Thanks!
