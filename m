From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-vm: fix script syntax and VM args
Date: Mon, 24 Sep 2018 11:15:42 +0000
Message-ID: <34409.rc219800396@nixpkgs.nixlore.dev>
In-Reply-To: <34409.patch.f777d2b719be@nixpkgs.nixlore.dev>
References: <34409@nixpkgs.nixlore.dev> <34409.patch.f777d2b719be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34409#discussion_r219800396
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -196,9 +197,17 @@ rec {
>      ${qemuBinary qemu} \
>        -nographic -no-reboot \
>        -device virtio-rng-pci \
> +      ${if "$diskInterface" == "scsi" then '' \
> +        \ # FIXME: /dev/sda is not created within the VM

How about using virtio-scsi-pci?
