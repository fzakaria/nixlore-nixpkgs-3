From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmware: move from services to virtualisation and add support for paravirtual controller
Date: Thu, 31 Jan 2019 02:19:16 +0000
Message-ID: <54917.rc252514399@nixpkgs.nixlore.dev>
In-Reply-To: <54917.rc252295868@nixpkgs.nixlore.dev>
References: <54917@nixpkgs.nixlore.dev> <54917.rc252295868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54917#discussion_r252514399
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

@peterhoeg ah that makes sense now. I'm using nixops, but I had copied the contents of hardware-configuration.nix onto my nixops box which manages the machine. So I did add it via copy & paste as opposed to explicitly.

Are you deploying to vmware over ssh? If so, do you not copy relevant details of hardware-configuration.nix into your nixops server?

PS. sorry for thread hijacking...
