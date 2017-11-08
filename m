From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ac - init at 0.1.1
Date: Wed, 08 Nov 2017 12:50:12 +0000
Message-ID: <31342.rc149658728@nixpkgs.nixlore.dev>
In-Reply-To: <31342.patch.ac3a4c7bce66@nixpkgs.nixlore.dev>
References: <31342@nixpkgs.nixlore.dev> <31342.patch.ac3a4c7bce66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31342#discussion_r149658728
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -370,6 +370,8 @@ with pkgs;
>  
>    acbuild = callPackage ../applications/misc/acbuild { };
>  
> +  ac = callPackage ../tools/system/ac { };

Two- and three-letter names like `ac` at top-level should be reserved for old well-known Unix utilities. I think it's better to call it `fastcat` or `ats-cat` to avoid confusion. Also, it should be under `../tools/misc`, like `coreutils`.
