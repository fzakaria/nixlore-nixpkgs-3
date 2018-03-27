From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_testing_bcachefs: 4.15.2018.02.09 -> 4.15.2018.03.22
Date: Tue, 27 Mar 2018 12:09:08 +0000
Message-ID: <37905.rc177400060@nixpkgs.nixlore.dev>
In-Reply-To: <37905.rc177394188@nixpkgs.nixlore.dev>
References: <37905@nixpkgs.nixlore.dev> <37905.rc177394188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37905#discussion_r177400060
X-GitHub-Login: wmertens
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

I'm guessing it's trying to create that path, which is of course bad. I wonder why, we should open an issue.

It is odd, since he even has a branch with nix support :) https://evilpiepirate.org/git/bcachefs-tools.git/commit/?h=dev

In the meantime, I'll merge, thanks!
