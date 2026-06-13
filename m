From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxcnc: module init
Date: Sat, 13 Jun 2026 21:59:54 +0000
Message-ID: <513364.rc3408667551@nixpkgs.nixlore.dev>
In-Reply-To: <513364.patch.fac049f32561@nixpkgs.nixlore.dev>
References: <513364@nixpkgs.nixlore.dev> <513364.patch.fac049f32561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513364#discussion_r3408667551
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260613215954.7jpx4ow5mpqpuCP10yPyRNqto4ako7JnkMG0GdeoHas@z>

> diff --git a/pkgs/by-name/li/linuxcnc/package.nix b/pkgs/by-name/li/linuxcnc/package.nix
> @@ -0,0 +1,414 @@
> [...]
> +    substituteInPlace hal/drivers/mesa-hostmot2/hm2_rpspi.c \
> +      --replace-fail '/sbin/rmmod' '${kmod}/bin/rmmod'
> +
> +    substituteInPlace module_helper/module_helper.c \
> +      --replace-fail '/sbin/insmod' '${kmod}/bin/insmod'
> +
> +    substituteInPlace module_helper/module_helper.c \
> +      --replace-fail '/sbin/rmmod' '${kmod}/bin/rmmod'

```suggestion
    substituteInPlace hal/drivers/mesa-hostmot2/hm2_rpspi.c \
      --replace-fail '/sbin/modprobe' '${kmod}/bin/modprobe' \
      --replace-fail '/sbin/rmmod' '${kmod}/bin/rmmod'

    substituteInPlace module_helper/module_helper.c \
      --replace-fail '/sbin/insmod' '${kmod}/bin/insmod' \
      --replace-fail '/sbin/rmmod' '${kmod}/bin/rmmod'
```
