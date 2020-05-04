From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: Add basic test
Date: Mon, 04 May 2020 20:35:04 +0000
Message-ID: <85029.rc419711495@nixpkgs.nixlore.dev>
In-Reply-To: <85029.rc419667268@nixpkgs.nixlore.dev>
References: <85029@nixpkgs.nixlore.dev> <85029.rc419667268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85029#discussion_r419711495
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

Indeed, it would be nice to extend this to aarch64. Currently I think `qemu-vm.nix` only works with x86_64. We'd need to use `AAVMF` instead of `OVMF.fd`, among possibly other things. I think this should be in another PR, however.
