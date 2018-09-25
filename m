From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-vm: fix script syntax and VM args
Date: Tue, 25 Sep 2018 04:25:19 +0000
Message-ID: <34409.rc220055280@nixpkgs.nixlore.dev>
In-Reply-To: <34409.patch.f777d2b719be@nixpkgs.nixlore.dev>
References: <34409@nixpkgs.nixlore.dev> <34409.patch.f777d2b719be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34409#discussion_r220055280
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -196,9 +197,17 @@ rec {
> [...]
>        -nographic -no-reboot \
>        -device virtio-rng-pci \
> +      ${if "$diskInterface" == "scsi" then '' \
> +        \ # FIXME: /dev/sda is not created within the VM
> +        -device lsi53c895a \
> +        -device scsi-hd,drive=hd,id=scsi1,bootindex=1 \
> +        ''${diskImage:+-drive file=$diskImage,media=disk,if=none,id=hd,cache=unsafe,werror=report} \
> +      '' else '' \

Note that when you leave out the `\`, the first newline is stripped, so this just adds another superfluous `\` to the table for which I don't see any reason here.
