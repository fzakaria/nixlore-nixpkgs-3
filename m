From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux kernel generic: use passAsFile for kernelConfig
Date: Mon, 09 Apr 2018 09:30:41 +0000
Message-ID: <38626.rc180036414@nixpkgs.nixlore.dev>
In-Reply-To: <38626.rc180009945@nixpkgs.nixlore.dev>
References: <38626@nixpkgs.nixlore.dev> <38626.rc180009945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38626#discussion_r180036414
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -104,7 +105,7 @@ let
>  
>        # Create the config file.
>        echo "generating kernel configuration..."
> -      echo "$kernelConfig" > "$buildRoot/kernel-config"
> +      cp -l "$kernelConfigPath" "$buildRoot/kernel-config"

Sure thing. Repushed with `ln -s` instead, and retested with sandbox.
```
lrwxrwxrwx 1 nixbld1 nixbld 49 Apr  9 18:30 /tmp/nix-build-linux-config-4.14.32.drv-0/linux-4.14.32/build/kernel-config -> /tmp/nix-build-linux-config-4.14.32.drv-0/.attr-0
```
