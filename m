From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tpacpi-bat: init at 3.0
Date: Mon, 07 Nov 2016 06:01:40 +0000
Message-ID: <20213.rc86716998@nixpkgs.nixlore.dev>
In-Reply-To: <20213.patch.8d0fd0447d13@nixpkgs.nixlore.dev>
References: <20213@nixpkgs.nixlore.dev> <20213.patch.8d0fd0447d13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20213#discussion_r86716998
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11018,6 +11018,8 @@ in
>  
>      tp_smapi = callPackage ../os-specific/linux/tp_smapi { };
>  
> +    tpacpi-bat = callPackage ../os-specific/linux/tpacpi-bat { };

There is no need for this packages to be in `linuxPackages` as it's just a script that doesn't depend on any specific kernel for building. Only out-of-tree kernel modules are typically in `linuxPackages`.
