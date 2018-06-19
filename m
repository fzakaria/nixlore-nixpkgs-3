From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/stage-1, nixos/f2fs: added F2FS resizing
Date: Tue, 19 Jun 2018 11:22:16 +0000
Message-ID: <42183.rc196384882@nixpkgs.nixlore.dev>
In-Reply-To: <42183.rc196384233@nixpkgs.nixlore.dev>
References: <42183@nixpkgs.nixlore.dev> <42183.rc196384233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42183#discussion_r196384882
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
> @@ -128,6 +128,13 @@ let
>          copy_bin_and_libs ${pkgs.e2fsprogs}/sbin/resize2fs
>        ''}

I think ext3 supports resizing too, and for ext2 to not support it would be illogical, as it is a common feature. Many filesystems support it.

I'll include your conditional in the next commit.
