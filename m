From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-vm: fix script syntax and VM args
Date: Mon, 24 Sep 2018 13:24:26 +0000
Message-ID: <34409.rc219833214@nixpkgs.nixlore.dev>
In-Reply-To: <34409.rc219800396@nixpkgs.nixlore.dev>
References: <34409@nixpkgs.nixlore.dev> <34409.rc219800396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34409#discussion_r219833214
X-GitHub-Login: xeji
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

Good idea, should be more efficent than lsi53c895a.
