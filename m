From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add option to build with gtk support
Date: Sun, 15 Apr 2018 15:19:58 +0000
Message-ID: <38930.rc181586526@nixpkgs.nixlore.dev>
In-Reply-To: <38930.rc181565644@nixpkgs.nixlore.dev>
References: <38930@nixpkgs.nixlore.dev> <38930.rc181565644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38930#discussion_r181586526
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13870,6 +13870,7 @@ with pkgs;
>    qemu_xen_4_10-light = lowPrio (qemu.override { hostCpuOnly = true; xenSupport = true; xen = xen_4_10-light; });
>  
>    qemu_test = lowPrio (qemu.override { hostCpuOnly = true; nixosTestRunner = true; });
> +  qemu_test_gtk = lowPrio (qemu.override { hostCpuOnly = true; nixosTestRunner = true; gtkSupport = true; });

So the only thing, which qemu_test, but not `qemu` is a patch for `9p`. If that would be added there as well, one could just use `qemu` in place for `system.build.qemu`. If then `gtk3` support is enabled as well in `qemu`, there would be no need for a separate `qemu_gtk`.
