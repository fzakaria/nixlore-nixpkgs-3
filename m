From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: kernel: Add linux-ck for 4.14, 4.19 and 5.0
Date: Sun, 07 Apr 2019 15:19:03 +0000
Message-ID: <59105.rc272839061@nixpkgs.nixlore.dev>
In-Reply-To: <59105.patch.6c8b2d26a876@nixpkgs.nixlore.dev>
References: <59105@nixpkgs.nixlore.dev> <59105.patch.6c8b2d26a876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59105#discussion_r272839061
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15079,6 +15106,11 @@ in
>    # - Update linuxPackages_latest to the latest version
>    # - Update the rev in ../os-specific/linux/kernel/linux-libre.nix to the latest one.
>  
> +  # linux-ck kernels.
> +  linuxPackages_4_14_ck = recurseIntoAttrs (linuxPackagesFor pkgs.linux_4_14_ck);
> +  linuxPackages_4_19_ck = recurseIntoAttrs (linuxPackagesFor pkgs.linux_4_19_ck);
> +  linuxPackages_5_0_ck  = recurseIntoAttrs (linuxPackagesFor pkgs.linux_5_0_ck);

do we really want these aliases ?
