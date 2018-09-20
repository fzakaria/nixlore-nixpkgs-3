From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installer: refactor
Date: Thu, 20 Sep 2018 14:54:15 +0000
Message-ID: <46510.rc219196665@nixpkgs.nixlore.dev>
In-Reply-To: <46510.rc216819659@nixpkgs.nixlore.dev>
References: <46510@nixpkgs.nixlore.dev> <46510.rc216819659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46510#discussion_r219196665
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
> @@ -0,0 +1,49 @@
> [...]
> +  environment.systemPackages = [
> +    # Include gparted for partitioning disks.
> +    pkgs.gparted
> +
> +    # Include some editors.
> +    pkgs.vim
> +    pkgs.bvi # binary editor
> +    pkgs.joe

Not really, though `bvi` only adds 136K and `joe` clocks in at 2.3M, hardly anything to worry about  (both on x86_64).
