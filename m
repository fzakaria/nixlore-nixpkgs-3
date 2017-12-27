From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: Avoid patchShebangs in the darwin build
Date: Wed, 27 Dec 2017 09:30:00 +0000
Message-ID: <33084.rc158786636@nixpkgs.nixlore.dev>
In-Reply-To: <33084.rc158785133@nixpkgs.nixlore.dev>
References: <33084@nixpkgs.nixlore.dev> <33084.rc158785133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33084#discussion_r158786636
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
> @@ -43,7 +43,9 @@ stdenv.mkDerivation rec {
>      # do not use "''${qemu_kvm}/bin/qemu-kvm" to avoid bound VMs to particular qemu derivations
>      substituteInPlace src/lxc/lxc_conf.c \
>        --replace 'lxc_path,' '"/run/libvirt/nix-emulators/libvirt_lxc",'
> -  '' + ''
> +  ''
> +  # "patchShebangs" causes issues in the Darwin build

good point, I'll add details into the description and point to the PR. Or if anyone can spot the cause, we could also apply a proper fix ;)
