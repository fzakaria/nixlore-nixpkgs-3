From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/virtualization: Options to add an extra disk in virtualbox VM
Date: Sun, 02 Jun 2019 13:27:52 +0000
Message-ID: <60246.rc289642625@nixpkgs.nixlore.dev>
In-Reply-To: <60246.patch.d127d851736c@nixpkgs.nixlore.dev>
References: <60246@nixpkgs.nixlore.dev> <60246.patch.d127d851736c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60246#discussion_r289642625
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/virtualbox-image.nix b/nixos/modules/virtualisation/virtualbox-image.nix
> @@ -64,6 +93,20 @@ in {
> [...]
> +
> +            parted --script $dataDiskImage -- \
> +              mklabel msdos \
> +              mkpart primary ext4 1MiB -1
> +            eval $(partx $dataDiskImage -o START,SECTORS --nr 1 --pairs)
> +            mkfs.ext4 -F -L ${cfg.extraDisk.label} $dataDiskImage -E offset=$(sectorsToBytes $START) $(sectorsToKilobytes $SECTORS)K
> +            echo "creating extra disk: data-disk.vmdk"
> +            ${pkgs.qemu}/bin/qemu-img convert -f raw -O vmdk $dataDiskImage data-disk.vmdk

Should this be using `createrawvmdk` instead like for the main disk?
