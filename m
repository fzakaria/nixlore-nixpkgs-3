From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-headers: Improve derivation, removing cross arg
Date: Thu, 24 Aug 2017 15:32:59 +0000
Message-ID: <28519.rc135049809@nixpkgs.nixlore.dev>
In-Reply-To: <28519.patch.791ce593ce06@nixpkgs.nixlore.dev>
References: <28519@nixpkgs.nixlore.dev> <28519.patch.791ce593ce06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28519#discussion_r135049809
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel-headers/4.4.nix b/pkgs/os-specific/linux/kernel-headers/4.4.nix
> @@ -1,43 +1,37 @@
> [...]
> +    if hostPlatform.system == "i686-linux" then "i386" else
> +    if hostPlatform.system == "x86_64-linux" then "x86_64" else
> +    if hostPlatform.system == "powerpc-linux" then "powerpc" else
> +    if hostPlatform.isArm then "arm" else
> +    abort "don't know what the kernel include directory is called for this platform");
>  
> -  buildInputs = [perl];
> +  # It may look odd that we use `stdenvNoCC`, and yet explicit depend on a cc.

@dezgeg Added this explanatory comment, as it does indeed look weird at first glance.
