From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linuxPackages.nvidiaPackages: move the driver derivation into binaries.nix, find nvidia-settings data via XDG
Date: Fri, 29 May 2026 17:06:05 +0000
Message-ID: <519313.rc3325834752@nixpkgs.nixlore.dev>
In-Reply-To: <519313.patch.a01368e25847@nixpkgs.nixlore.dev>
References: <519313@nixpkgs.nixlore.dev> <519313.patch.a01368e25847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519313#discussion_r3325834752
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260529170605.z6O_ag3Bx4Rq9j6qpKxLPsuD7-FdGNibdJ8wlwXk2OE@z>

> diff --git a/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix b/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix
> @@ -8,23 +6,26 @@ nvidia_x11: sha256:
>    zlib,
>    glibc,
>    versionCheckHook,
> +  nvidia_x11,

This is now only used for `meta.platforms`, but technically this can probably be compiled for more platforms than the driver supports. So we can remove it.
