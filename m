From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] futhark: build and install manpages
Date: Mon, 30 Mar 2020 01:04:55 +0000
Message-ID: <83716.rc399882427@nixpkgs.nixlore.dev>
In-Reply-To: <83716.patch.f8fdf1f815a2@nixpkgs.nixlore.dev>
References: <83716@nixpkgs.nixlore.dev> <83716.patch.f8fdf1f815a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83716#discussion_r399882427
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -572,17 +572,36 @@ self: super: builtins.intersectAttrs super {
> [...]
> +              --set NIX_CC_WRAPPER_x86_64_unknown_linux_gnu_TARGET_HOST 1 \
> +              --set NIX_CFLAGS_COMPILE "-I${opencl-headers}/include" \
> +              --set NIX_CFLAGS_LINK "-L${ocl-icd}/lib"
> +            '';
> +    in overrideCabal (addBuildTool super.futhark makeWrapper)
> +      (_drv: {
> +        buildDepends = [python37Packages.sphinx];
> +

```suggestion
    in overrideCabal (addBuildTools super.futhark [makeWrapper python37Packages.sphinx])
      (_drv: {
```
