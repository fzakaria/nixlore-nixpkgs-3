From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: ZED config module
Date: Sat, 23 Nov 2019 19:56:57 +0000
Message-ID: <72734.rc349887465@nixpkgs.nixlore.dev>
In-Reply-To: <72734.patch.c082e13ecbed@nixpkgs.nixlore.dev>
References: <72734@nixpkgs.nixlore.dev> <72734.patch.c082e13ecbed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72734#discussion_r349887465
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -389,8 +421,25 @@ in
>          zfsSupport = true;
>        };
>  
> -      environment.etc."zfs/zed.d".source = "${packages.zfsUser}/etc/zfs/zed.d/";
> -      environment.etc."zfs/zpool.d".source = "${packages.zfsUser}/etc/zfs/zpool.d/";
> +      services.zfs.zed.settings = {
> +        ZED_EMAIL_PROG = mkDefault "${pkgs.mailutils}/bin/mail";

I believe using `pkgs.system-sendmail` might be appropriate here
