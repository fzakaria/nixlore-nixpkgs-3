From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Thu, 26 Jan 2017 11:25:37 +0000
Message-ID: <16654.rc97975171@nixpkgs.nixlore.dev>
In-Reply-To: <16654.patch.4aa0923009da@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev> <16654.patch.4aa0923009da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#discussion_r97975171
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
> @@ -92,13 +92,14 @@ fi
>  mkdir -m 0755 -p $mountPoint/dev $mountPoint/proc $mountPoint/sys $mountPoint/etc $mountPoint/run $mountPoint/home
>  mkdir -m 01777 -p $mountPoint/tmp
>  mkdir -m 0755 -p $mountPoint/tmp/root
> -mkdir -m 0755 -p $mountPoint/var
> +mkdir -m 0755 -p $mountPoint/var/permissions-wrappers

why do we need this mkdir now if we didn't need this before for `/var/setuid-wrappers`?
