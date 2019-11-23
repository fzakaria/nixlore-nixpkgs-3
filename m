From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: ZED config module
Date: Sat, 23 Nov 2019 19:53:01 +0000
Message-ID: <72734.rc349887329@nixpkgs.nixlore.dev>
In-Reply-To: <72734.patch.c082e13ecbed@nixpkgs.nixlore.dev>
References: <72734@nixpkgs.nixlore.dev> <72734.patch.c082e13ecbed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72734#discussion_r349887329
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -389,8 +421,25 @@ in
> [...]
> +
> +      environment.etc = let
> +        zedDFiles = "${packages.zfsUser}/etc/zfs/zed.d";
> +      in genAttrs
> +        (map
> +          (file: "zfs/zed.d/${file}")
> +          (filter
> +            (file: if file == "zed.rc" then false else true)

Same as `file: file != "zed.rc"`
