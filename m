From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/installer: port to python
Date: Tue, 19 Nov 2019 09:55:28 +0000
Message-ID: <73237.rc347826899@nixpkgs.nixlore.dev>
In-Reply-To: <73237.rc344837342@nixpkgs.nixlore.dev>
References: <73237@nixpkgs.nixlore.dev> <73237.rc344837342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73237#discussion_r347826899
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -68,160 +67,167 @@ let
> [...]
> -      # FIXME don't duplicate the -enable-kvm etc. flags here yet again!
> -      qemuFlags =
> -        (if system == "x86_64-linux" then "-m 768 " else "-m 512 ") +
> -        (optionalString (system == "x86_64-linux") "-cpu kvm64 ") +
> -        (optionalString (system == "aarch64-linux") "-enable-kvm -machine virt,gic-version=host -cpu host ");
> +      makeMachineConfig = name: pythonDict ({
> +        inherit name;
> +        # FIXME don't duplicate the -enable-kvm etc. flags here yet again!

i double checked. the options set here, are exactly the ones in `qemu-flags.nix` except the ram (`-m`) option.

The bigger picture situation is as follows:
- the vm used initially is set up using [qemu-vm.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/qemu-vm.nix#L121) which respects the options from [qemu-flags.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/qemu-flags.nix) and thus does not use the flags defined in [installer.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/installer.nix#L75)
- only the machines created with `create_machine` in [installer.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/installer.nix#L124) do not use the flags defined in `qemu-flags.nix` as they use a completly different codepath, namely `create_startcommand` from [test-driver.py](https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/test-driver/test-driver.py#L241) which uses `qemu-kvm` only
