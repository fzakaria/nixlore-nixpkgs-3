From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux-libre: init
Date: Tue, 21 Aug 2018 09:58:07 +0000
Message-ID: <45411.rc211547582@nixpkgs.nixlore.dev>
In-Reply-To: <45411.patch.34a7e678b2f0@nixpkgs.nixlore.dev>
References: <45411@nixpkgs.nixlore.dev> <45411.patch.34a7e678b2f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45411#discussion_r211547582
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14210,6 +14210,12 @@ with pkgs;
>    linuxPackages_hardkernel_latest = linuxPackages_hardkernel_4_14;
>    linux_hardkernel_latest = linuxPackages_hardkernel_latest.kernel;
>  
> +  # GNU Linux-libre kernels
> +  linuxPackages-libre = recurseIntoAttrs (linuxPackagesFor linux-libre);
> +  linux-libre = callPackage ../os-specific/linux/kernel/linux-libre.nix {};
> +  linuxPackages_latest-libre = recurseIntoAttrs (linuxPackagesFor linux_latest-libre);
> +  linux_latest-libre = linux-libre.override { linux = linux_latest; };

Do we really need both latest and stable?
