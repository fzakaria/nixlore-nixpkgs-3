From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/kernel: enable automatic cpu hotplug support
Date: Mon, 22 Jul 2019 23:26:43 +0000
Message-ID: <65273.rc306073509@nixpkgs.nixlore.dev>
In-Reply-To: <65273.patch.3d1905e3f5d8@nixpkgs.nixlore.dev>
References: <65273@nixpkgs.nixlore.dev> <65273.patch.3d1905e3f5d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65273#discussion_r306073509
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -701,9 +701,12 @@ let
>      } // optionalAttrs (stdenv.hostPlatform.system == "x86_64-linux" || stdenv.hostPlatform.system == "aarch64-linux") {
>        # Enable memory hotplug support
>        # Allows you to dynamically add & remove memory to a VM client running NixOS without requiring a reboot
> +      ACPI_HOTPLUG_CPU = yes;
>        ACPI_HOTPLUG_MEMORY = yes;
> +      MEMORY_HOTPLUG_AUTOONLINE = yes;

```
warning: unused option: MEMORY_HOTPLUG_AUTOONLINE
```

The configuration option is not part of the [LKDDb](https://cateee.net/lkddb/).
