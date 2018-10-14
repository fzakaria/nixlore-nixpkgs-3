From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11_beta: reinit at 410.57
Date: Sun, 14 Oct 2018 23:39:01 +0000
Message-ID: <45030.rc225014606@nixpkgs.nixlore.dev>
In-Reply-To: <45030.rc224996769@nixpkgs.nixlore.dev>
References: <45030@nixpkgs.nixlore.dev> <45030.rc224996769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45030#discussion_r225014606
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
> @@ -23,35 +23,42 @@
> [...]
>      src =
> -      if stdenv.hostPlatform.system == "i686-linux" then
> -        fetchurl {
> -          url = "https://download.nvidia.com/XFree86/Linux-x86/${version}/NVIDIA-Linux-x86-${version}${pkgSuffix}.run";
> -          sha256 = sha256_32bit;
> -        }
> -      else if stdenv.hostPlatform.system == "x86_64-linux" then
> +      if stdenv.hostPlatform.system == "x86_64-linux" then

If I remember what happened correctly, my system seemed to always evaluate i686 as true for some reason so I never got up to x86_64.
