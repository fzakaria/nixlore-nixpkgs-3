From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix the vmWithBootloader attribute of nixos
Date: Wed, 24 Jul 2019 03:01:00 +0000
Message-ID: <65133.rc306610533@nixpkgs.nixlore.dev>
In-Reply-To: <65133.rc305597912@nixpkgs.nixlore.dev>
References: <65133@nixpkgs.nixlore.dev> <65133.rc305597912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65133#discussion_r306610533
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -142,7 +145,7 @@ let
>            buildInputs = [ pkgs.utillinux ];
>            QEMU_OPTS = if cfg.useEFIBoot
>                        then "-pflash $out/bios.bin -nographic -serial pty"
> -                      else "-nographic -serial pty";
> +                      else "-nographic -serial mon:stdio";

`pty` silently fails, making debug much more difficult
and yeah, i should probably fix the other branch also
