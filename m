From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11_beta: stable -> 430.09
Date: Wed, 24 Apr 2019 10:19:57 +0000
Message-ID: <60121.rc278055610@nixpkgs.nixlore.dev>
In-Reply-To: <60121.patch.0f9672d28d85@nixpkgs.nixlore.dev>
References: <60121@nixpkgs.nixlore.dev> <60121.patch.0f9672d28d85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60121#discussion_r278055610
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
> @@ -41,7 +41,10 @@ let
>      src =
>        if stdenv.hostPlatform.system == "x86_64-linux" then
>          fetchurl {
> -          url = "https://download.nvidia.com/XFree86/Linux-x86_64/${version}/NVIDIA-Linux-x86_64-${version}${pkgSuffix}.run";
> +          urls = [

Since this change affects all versions, did you check if older versions still build? If not please try e.g.
```
nix-build . -A linuxPackages_4_14.nvidia_x11_legacy340
```
