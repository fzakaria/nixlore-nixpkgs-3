From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/qemu-vm: Option to use squashfs Nix store closure instead of virtfs access to host's store
Date: Fri, 03 Jul 2020 18:15:04 +0000
Message-ID: <72354.rc449675386@nixpkgs.nixlore.dev>
In-Reply-To: <72354.rc429624834@nixpkgs.nixlore.dev>
References: <72354@nixpkgs.nixlore.dev> <72354.rc429624834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72354#discussion_r449675386
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -282,16 +308,50 @@ in
> [...]
> +      mkOption {
> +        default = true;
> +        type = types.bool;
> +        description =
> +          ''
> +            Share /tmp/shared with the host.
> +          '';
> +      };

I don't know.

By default they point at the same directory in the host.  The test framework points them at different directories by setting `SHARED_DIR`.

History:
* Aug 2011 d75efe4aa184c4fa89241cf3df2f04616f3ba93f edolstra: Introduced /tmp/xchg: "For security, don't mount the entire host filesystem."
* Aug 2012 a025e7e7e287c2539d883bd40a769ae29f9087ff edolstra: Introduced /tmp/shared: "Provide a common share between VMs to allow easy communication"
* May 2020 d85dc4f6902819be8277d1d65414e51bfbef0ac6 erikarvstedt: Mentions "xchg is advertised as a bidirectional exchange dir."

Current uses I could find:
| Mount | Purpose | Location |
| --- | --- | --- |
| xchg | coverage-data | nixos/modules/testing/test-instrumentation.nix nixos/lib/test-driver/test-driver.pl |
| xchg | runInMachine | nixos/lib/testing.nix |
| shared | copy_from_host copy_from_vm | nixos/lib/test-driver/test-driver.py |


I just want a lever to turn them off.  I guess it makes more sense to be one lever rather than two.

I combined these two options into one and added a note about what these directories are currently used for in the option description.
