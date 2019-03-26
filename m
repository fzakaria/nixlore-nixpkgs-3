From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmware: move from services to virtualisation and add support for paravirtual controller
Date: Tue, 26 Mar 2019 07:45:33 +0000
Message-ID: <54917.rc268973050@nixpkgs.nixlore.dev>
In-Reply-To: <54917.rc252295868@nixpkgs.nixlore.dev>
References: <54917@nixpkgs.nixlore.dev> <54917.rc252295868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54917#discussion_r268973050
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

> Are you implying that you don't copy/paste hardware-configuration.nix from the target nixos machine onto your nixops machine and then deploy?

That is correct.

> I would appreciate any details you could share as you're leaving me with the feeling i'm completely missing some very important concepts with nixops.

It has nothing to do with any special nixops features but simply:

1. Modularize as much as possible, and
2. Convention over configuration

If the root FS always has the label "root", you can include a common profile like this (in this case called ```default_disk_layout.nix```:

```
{ ... }:

{
  fileSystems."/" = {
    device = "/dev/disk/by-label/root";
    fsType = "btrfs";
    options = [ "subvol=nixos" "noatime" "compress=lzo" ];
  };
}
```

Pull in a shared profile for everything running on HyperV and another for everything running on ESX.
