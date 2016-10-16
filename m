From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11: 367.35 -> 367.57
Date: Sun, 16 Oct 2016 15:09:09 +0000
Message-ID: <19467.rc83553186@nixpkgs.nixlore.dev>
In-Reply-To: <19467.rc83158250@nixpkgs.nixlore.dev>
References: <19467@nixpkgs.nixlore.dev> <19467.rc83158250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19467#discussion_r83553186
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -12,28 +12,30 @@ assert (!libsOnly) -> kernel != null;
> [...]
> +        sha256 = "1fw87nvbf8dmy7clwmm7jwp842c78mkz9bcb060wbihsywkfkm23";
>        }
>      else if stdenv.system == "x86_64-linux" then
>        fetchurl {
> -        url = "http://download.nvidia.com/XFree86/Linux-x86_64/${versionNumber}/NVIDIA-Linux-x86_64-${versionNumber}-no-compat32.run";
> -        sha256 = "0m4k8f0212l63h22wk6hgi8fbfsgxqih5mizsw4ixqqmjd75av4a";
> +        url = "http://us.download.nvidia.com/XFree86/Linux-x86_64/${versionNumber}/NVIDIA-Linux-x86_64-${versionNumber}.run";
> +        sha256 = "0lc87bgr29l9idhy2a4bsplkwx9r0dz9kjhcc5xq2xqkkyr5sqd1";

I just verified their other mirrors and found they now contain this version. I just pushed an update to fix it to both release-16.09 and unstable.
