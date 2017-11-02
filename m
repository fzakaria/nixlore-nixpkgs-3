From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-prepare-root: chmod if dir already exists, fixes #22413
Date: Thu, 02 Nov 2017 18:11:01 +0000
Message-ID: <31071.rc148617131@nixpkgs.nixlore.dev>
In-Reply-To: <31071.patch.2c9e195eedad@nixpkgs.nixlore.dev>
References: <31071@nixpkgs.nixlore.dev> <31071.patch.2c9e195eedad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31071#discussion_r148617131
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-prepare-root.sh b/nixos/modules/installer/tools/nixos-prepare-root.sh
> @@ -30,25 +30,39 @@ if ! test -e "$mountPoint"; then
> [...]
> +
> +
>  # Create a few of the standard directories in the target root directory.
> -mkdir -m 0755 -p $mountPoint/dev $mountPoint/proc $mountPoint/sys $mountPoint/etc $mountPoint/run $mountPoint/home
> -mkdir -m 01777 -p $mountPoint/tmp
> -mkdir -m 0755 -p $mountPoint/tmp/root
> -mkdir -m 0755 -p $mountPoint/var
> -mkdir -m 0700 -p $mountPoint/root

I think the `install` command does both creating a directory and change permission in one shot.
