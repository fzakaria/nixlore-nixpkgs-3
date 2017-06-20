From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linux-testing-bcachefs: init at 87a9a6e
Date: Tue, 20 Jun 2017 13:04:06 +0000
Message-ID: <25603.rc122968455@nixpkgs.nixlore.dev>
In-Reply-To: <25603.rc122647410@nixpkgs.nixlore.dev>
References: <25603@nixpkgs.nixlore.dev> <25603.rc122647410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25603#discussion_r122968455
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

that would be nice indeed.

i will look into it!

reference for myself: https://nixos.org/nixos/manual/index.html#sec-building-cd
