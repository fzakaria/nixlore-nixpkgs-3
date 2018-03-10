From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xenPackages: deprecate Xen 4.5, security support ended
Date: Sat, 10 Mar 2018 20:59:22 +0000
Message-ID: <36770.rc173634713@nixpkgs.nixlore.dev>
In-Reply-To: <36770.patch.3e3d72b95a2d@nixpkgs.nixlore.dev>
References: <36770@nixpkgs.nixlore.dev> <36770.patch.3e3d72b95a2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36770#discussion_r173634713
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18353,9 +18353,9 @@ with pkgs;
>  
>    xenPackages = recurseIntoAttrs (callPackage ../applications/virtualization/xen/packages.nix {});
>  
> -  xen = xenPackages.xen_4_5-vanilla;
> -  xen-slim = xenPackages.xen_4_5-slim;
> -  xen-light = xenPackages.xen_4_5-light;
> +  xen = xenPackages.xen_4_8-vanilla;

Any reason it is not a version-less reference to `xenPackages.xen-vanilla`?
