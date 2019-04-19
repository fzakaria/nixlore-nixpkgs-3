From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Removes zfs from only the "new_kernel" installer variants
Date: Fri, 19 Apr 2019 18:08:14 +0000
Message-ID: <59863.rc277053491@nixpkgs.nixlore.dev>
In-Reply-To: <59863.rc276995455@nixpkgs.nixlore.dev>
References: <59863@nixpkgs.nixlore.dev> <59863.rc276995455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59863#discussion_r277053491
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/base.nix b/nixos/modules/profiles/base.nix
> @@ -49,7 +49,7 @@
>    ];
>  
>    # Include support for various filesystems.
> -  boot.supportedFilesystems = [ "btrfs" "reiserfs" "vfat" "f2fs" "xfs" "zfs" "ntfs" "cifs" ];
> +  boot.supportedFilesystems = lib.mkDefault [ "btrfs" "reiserfs" "vfat" "f2fs" "xfs" "zfs" "ntfs" "cifs" ];

Hmm. Looks like it can't be done through comparing `config.boot.kernelPackages.kernel.version`; infinite recursion, which I think is coming from the zfs task, which also looks at supportedFilesystems, and `config.boot.kernelPackages`. Though I'm unsure about the diagnosis.
