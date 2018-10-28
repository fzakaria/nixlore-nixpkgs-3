From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpuset: init at 1.5.8
Date: Sun, 28 Oct 2018 20:10:53 +0000
Message-ID: <48765.rc228763105@nixpkgs.nixlore.dev>
In-Reply-To: <48765.patch.094105efa10d@nixpkgs.nixlore.dev>
References: <48765@nixpkgs.nixlore.dev> <48765.patch.094105efa10d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48765#discussion_r228763105
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14402,6 +14402,8 @@ with pkgs;
>  
>      cpupower = callPackage ../os-specific/linux/cpupower { };
>  
> +    cpuset = callPackage ../os-specific/linux/cpuset { };
> +

Oh actually one more thing I just noticed: This doesn't seem to be a kernel package, so it shouldn't be in the `linuxPackages` attribute set, but rather a top-level attribute. Just move this line to somewhere outside `linuxPackagesFor`. There is a loose order in `all-packages.nix` which you could try to follow too (see very top), but really it's all over the place.
