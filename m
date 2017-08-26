From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linux-testing-bcachefs: init at 87a9a6e
Date: Sat, 26 Aug 2017 16:01:24 +0000
Message-ID: <25603.rc135391794@nixpkgs.nixlore.dev>
In-Reply-To: <25603.rc122647410@nixpkgs.nixlore.dev>
References: <25603@nixpkgs.nixlore.dev> <25603.rc122647410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25603#discussion_r135391794
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/bcachefs.nix b/nixos/modules/tasks/filesystems/bcachefs.nix
> @@ -0,0 +1,24 @@
> [...]
> +  inInitrd = any (fs: fs == "bcachefs") config.boot.initrd.supportedFilesystems;
> +
> +in
> +
> +{
> +  config = mkIf (any (fs: fs == "bcachefs") config.boot.supportedFilesystems) {
> +
> +    system.fsPackages = [ pkgs.bcachefs-tools ];

It works now!

I will publish a tutorial on how to install NixOS with a bcachefs root partition later.

Get ISO here: https://davidak.de/tmp/nixos-17.09.git.226a295-x86_64-linux-with-bcachefs.iso

**update**: rebased now to resolve merge conflicts. (not tested again tho)

https://github.com/davidak/nixos-config/tree/master/install-iso-bcachefs
