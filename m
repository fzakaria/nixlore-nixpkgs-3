From: "michalpalka" <michalpalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pvgrub_image: add package
Date: Wed, 05 Jul 2017 11:34:19 +0000
Message-ID: <25724.rc125619140@nixpkgs.nixlore.dev>
In-Reply-To: <25724.rc125166127@nixpkgs.nixlore.dev>
References: <25724@nixpkgs.nixlore.dev> <25724.rc125166127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25724#discussion_r125619140
X-GitHub-Login: michalpalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/grub/pvgrub_image/default.nix b/pkgs/tools/misc/grub/pvgrub_image/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  buildCommand = ''
> +    cp ${configs}/* .
> +    tar -cf memdisk.tar grub.cfg
> +    # We include all modules except all_video.mod as otherwise grub will fail printing "no symbol table"
> +    # if we include it.
> +    grub-mkimage -O ${efiSystemsBuild.${stdenv.system}.target}-xen -c grub-bootstrap.cfg \
> +      -m memdisk.tar -o grub-${efiSystemsBuild.${stdenv.system}.target}-xen.bin \
> +      `ls ${grub2_xen}/lib/grub/${efiSystemsBuild.${stdenv.system}.target}-xen/ |grep 'mod''$'|grep -v '^all_video\.mod''$'`

I have put quotes around all file names with variables in them, and addressed the other changes. Please let me know if this is what you wanted.
