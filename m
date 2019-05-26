From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11_legacy390: use patches from archlinux
Date: Sun, 26 May 2019 09:03:04 +0000
Message-ID: <62064.rc287588803@nixpkgs.nixlore.dev>
In-Reply-To: <62064.rc287588544@nixpkgs.nixlore.dev>
References: <62064@nixpkgs.nixlore.dev> <62064.rc287588544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62064#discussion_r287588803
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -41,7 +41,15 @@ rec {
> [...]
> +    (fetchurl {
> +      url = "https://git.archlinux.org/svntogit/packages.git/plain/trunk/kernel-4.16.patch?h=2ad07241ea525a6b6b555b6cb96a97634a4b2cb0";
> +      sha256 = "11b3dp0na496rn13v5q4k66bf61174800g36rcwj42r0xj9cfak2";
> +    })
> +    (fetchurl {
> +      url = "https://git.archlinux.org/svntogit/packages.git/plain/trunk/kernel-5.1.patch?h=42d50ef8d6048608d18bdf2c296dd335260c5a1a";
> +      sha256 = "03v46ym2bcckg9q2xrilkg21hfiwypr6gl4jmly2q3m4yza9ja6r";
> +    })];

`pkgs/os-specific/linux/nvidia-x11/drm_mode_connector.patch` didn't apply cleanly anymore. I deleted it now and updated the commit.

I wanted to stick with what archlinux provides, as their patches use `#if LINUX_VERSION_CODE < KERNEL_VERSION(…)` and seem to apply on recent kernels.
