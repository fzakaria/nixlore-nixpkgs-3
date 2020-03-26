From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/azure: improve azure module, add new maintainer scripts/examples/demo
Date: Thu, 26 Mar 2020 17:02:21 +0000
Message-ID: <78827.rc398737912@nixpkgs.nixlore.dev>
In-Reply-To: <78827.patch.7cf76d924554@nixpkgs.nixlore.dev>
References: <78827@nixpkgs.nixlore.dev> <78827.patch.7cf76d924554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78827#discussion_r398737912
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/azure-image.nix b/nixos/modules/virtualisation/azure-image.nix
> @@ -2,27 +2,37 @@
> [...]
> +      '';
> +    };
> +  };
> +  config = {
> +    system.build.azureImage = import ../../lib/make-disk-image.nix {
> +      name = "azure-image";
> +      postVM = ''
> +        ${pkgs.vmTools.qemu}/bin/qemu-img convert -f raw -o subformat=fixed,force_size -O vpc $diskImage $out/disk.vhd

```suggestion
        ${pkgs.vmTools.qemu}/bin/qemu-img convert -f raw -o subformat=fixed,force_size -O vpc $diskImage $out/disk.vhd
        rm $diskImage
```
```
$ ls ./result
disk.vhd  nixos.img
```
