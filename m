From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmware: move from services to virtualisation and add support for paravirtual controller
Date: Thu, 31 Jan 2019 02:05:42 +0000
Message-ID: <54917.rc252512446@nixpkgs.nixlore.dev>
In-Reply-To: <54917.rc252295868@nixpkgs.nixlore.dev>
References: <54917@nixpkgs.nixlore.dev> <54917.rc252295868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54917#discussion_r252512446
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/vmware-guest.nix b/nixos/modules/virtualisation/vmware-guest.nix
> @@ -25,6 +23,8 @@ in
>        message = "VMWare guest is not currently supported on ${pkgs.stdenv.system}";
>      } ];
>  
> +    boot.initrd.kernelModules = [ "vmw_pvscsi" ];

If you did a normal install of NixOS, it would be auto-detected by the installer and placed in ```hardware-configuration.nix``` - did you check that file?

So as long as you run a local ```nixos-rebuild``` in the VM, this will not change anything. It becomes necessary when using something like ```nixops``` to push out changes where locally generated/installed .nix files are ignored.
