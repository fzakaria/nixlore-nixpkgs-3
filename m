From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: Add basic test
Date: Tue, 05 May 2020 15:33:18 +0000
Message-ID: <85029.rc420202637@nixpkgs.nixlore.dev>
In-Reply-To: <85029.rc419667268@nixpkgs.nixlore.dev>
References: <85029@nixpkgs.nixlore.dev> <85029.rc419667268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85029#discussion_r420202637
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -291,6 +291,7 @@ in
>    syncthing-relay = handleTest ./syncthing-relay.nix {};
>    systemd = handleTest ./systemd.nix {};
>    systemd-analyze = handleTest ./systemd-analyze.nix {};
> +  systemd-boot = handleTestOn ["x86_64-linux"] ./systemd-boot.nix {};

So the installer test `simpleUefiSystemdBoot` actually has some special logic for aarch64 which does not currently have an analogue in `qemu-vm.nix`:
https://github.com/NixOS/nixpkgs/blob/694ac1b127ce34fb3bf5890232e1375b3911867c/nixos/tests/installer.nix#L72

It doesn't look very complicated, but didn't immediately work when I tried moving that logic into `qemu-vm.nix`.  I'll keep working on it, but I think it'd be better to put it in a new PR where we try to get `nixos-rebuild build-vm-with-bootloader` with UEFI working on aarch64.
