From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/stage-1, nixos/f2fs: added F2FS resizing
Date: Tue, 19 Jun 2018 09:21:53 +0000
Message-ID: <42183.rc196351701@nixpkgs.nixlore.dev>
In-Reply-To: <42183.rc196342402@nixpkgs.nixlore.dev>
References: <42183@nixpkgs.nixlore.dev> <42183.rc196342402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42183#discussion_r196351701
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
> @@ -126,6 +126,10 @@ let
>        ${optionalString (any (fs: fs.autoResize) fileSystems) ''
>          # We need mke2fs in the initrd.
>          copy_bin_and_libs ${pkgs.e2fsprogs}/sbin/resize2fs
> +        # Copy also f2fs-tools' fsck and resize
> +        # TODO: separate these in case no f2fs fs are present

I thought about it, but I don't seem to understand how this conditional works: `(any (fs: fs.autoResize) fileSystems)`

If you can explain it or link me to documentation how this works, I'd be happy to implement separate conditions for ext* and f2fs resizing like this:
```
if anyfs.type("f2fs").hasparam(autoresize):
    # include f2fs-tools
if anyfs.type("ext*").hasparam(autoresize):
    # include e2fsprogs
```
