From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] really check requiredKernelConfig
Date: Sun, 11 Jul 2021 05:13:44 +0000
Message-ID: <69013.rc667423446@nixpkgs.nixlore.dev>
In-Reply-To: <69013.patch.e155c73ad876@nixpkgs.nixlore.dev>
References: <69013@nixpkgs.nixlore.dev> <69013.patch.e155c73ad876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69013#discussion_r667423446
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
> @@ -321,7 +321,27 @@ in
>  
>      # nixpkgs kernels are assumed to have all required features
>      assertions = if config.boot.kernelPackages.kernel ? features then [] else

```suggestion
    assertions =
```
