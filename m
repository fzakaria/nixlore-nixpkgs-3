From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos doc: document the installation process from other distros as well as NIXOS_LUSTRATE
Date: Sun, 04 Mar 2018 16:22:55 +0000
Message-ID: <36272.rc172054623@nixpkgs.nixlore.dev>
In-Reply-To: <36272.patch.80ea345494b8@nixpkgs.nixlore.dev>
References: <36272@nixpkgs.nixlore.dev> <36272.patch.80ea345494b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36272#discussion_r172054623
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-enter.sh b/nixos/modules/installer/tools/nixos-enter.sh
> @@ -15,8 +15,8 @@ else
>  fi
>  
>  mountPoint=/mnt
> -command=("bash" "--login")
>  system=/nix/var/nix/profiles/system
> +command=($system/sw/bin/bash "--login")

@edolstra — just FYI, I've added added full paths to `bash` in `nixos-enter`
