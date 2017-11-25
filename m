From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Aarch64 Netboot
Date: Sat, 25 Nov 2017 16:48:22 +0000
Message-ID: <32031.rc153049737@nixpkgs.nixlore.dev>
In-Reply-To: <32031@nixpkgs.nixlore.dev>
References: <32031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32031#discussion_r153049737
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12227,7 +12227,7 @@ with pkgs;
>    qemu_xen = lowPrio (qemu.override { x86Only = true; xenSupport = true; xen = xen-slim; });
>    qemu_xen-light = lowPrio (qemu.override { x86Only = true; xenSupport = true; xen = xen-light; });
>  
> -  qemu_test = lowPrio (qemu.override { x86Only = true; nixosTestRunner = true; });
> +  qemu_test = lowPrio (qemu.override { x86Only = false; nixosTestRunner = true; });

This might depend on my changes to pkgs/applications/virtualization/qemu/default.nix ... thoughts?
