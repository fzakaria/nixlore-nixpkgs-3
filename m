From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: virtualisation: Add option to allow EFI firmware to be mutable
Date: Wed, 30 Dec 2026 11:13:54 +0000
Message-ID: <589753.rc5097329906@nixpkgs.nixlore.dev>
In-Reply-To: <589753.patch.5750374c090f@nixpkgs.nixlore.dev>
References: <589753@nixpkgs.nixlore.dev> <589753.patch.5750374c090f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589753#discussion_r5097329906
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230111354.ak_5j36O_uOFn3RmIBryDL9Xx9rdiFzT3Trj6Ga3Gvk@z>

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -1029,6 +1035,8 @@ in
>          defaultText = literalExpression "cfg.useBootLoader";
>          description = "Whether to keep EFI variable values from the generated system image";
>        };
> +
> +      mutableFirmware = mkEnableOption "Whether to allow firmware to be mutatable.";

mkEnableOption already prefixes "Whether to enable ".

```suggestion

      mutableFirmware = mkEnableOption "mutable EFI firmware";
```
