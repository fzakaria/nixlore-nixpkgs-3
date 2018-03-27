From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_testing_bcachefs: 4.15.2018.02.09 -> 4.15.2018.03.22
Date: Tue, 27 Mar 2018 12:05:23 +0000
Message-ID: <37905.rc177399162@nixpkgs.nixlore.dev>
In-Reply-To: <37905.rc177394188@nixpkgs.nixlore.dev>
References: <37905@nixpkgs.nixlore.dev> <37905.rc177394188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37905#discussion_r177399162
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bcachefs-tools/Makefile.patch b/pkgs/tools/filesystems/bcachefs-tools/Makefile.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/Makefile
> ++++ b/Makefile
> +@@ -47,7 +47,7 @@ ifeq ($(PREFIX),/usr)
> + 	INITRAMFS_DIR=$(PREFIX)/share/initramfs-tools
> + else
> + 	ROOT_SBINDIR=$(PREFIX)/sbin
> +-	INITRAMFS_DIR=/etc/initramfs-tools
> ++	INITRAMFS_DIR=$(PREFIX)/etc/initramfs-tools

It wouldn't finish the `make install` command without it.
The path there is absolute, and assumed a normal linux installation, not something like NixOS.
Recently upstream added some initramfs stuff, so that's what that's about.
