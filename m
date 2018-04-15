From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add option to build with gtk support
Date: Sun, 15 Apr 2018 16:12:17 +0000
Message-ID: <38930.rc181588241@nixpkgs.nixlore.dev>
In-Reply-To: <38930.rc181565644@nixpkgs.nixlore.dev>
References: <38930@nixpkgs.nixlore.dev> <38930.rc181565644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38930#discussion_r181588241
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13870,6 +13870,7 @@ with pkgs;
>    qemu_xen_4_10-light = lowPrio (qemu.override { hostCpuOnly = true; xenSupport = true; xen = xen_4_10-light; });
>  
>    qemu_test = lowPrio (qemu.override { hostCpuOnly = true; nixosTestRunner = true; });
> +  qemu_test_gtk = lowPrio (qemu.override { hostCpuOnly = true; nixosTestRunner = true; gtkSupport = true; });

That patch overrides some `9p` permission checks and should not be used in production for security reasons, so we do need a separate `qemu_test`. Anyway, why don't we keep it simple and enable `gtk3` support by default (except for `qemu-xen` which never needs graphics and should be kept small)? We can add variants later as needed.
