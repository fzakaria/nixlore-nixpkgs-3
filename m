From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add AMDGPU-PRO driver
Date: Wed, 28 Sep 2016 15:03:59 +0000
Message-ID: <18861.rc80939000@nixpkgs.nixlore.dev>
In-Reply-To: <18861.patch.3b4ce6245135@nixpkgs.nixlore.dev>
References: <18861@nixpkgs.nixlore.dev> <18861.patch.3b4ce6245135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18861#discussion_r80939000
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/amdgpu-pro/default.nix b/pkgs/os-specific/linux/amdgpu-pro/default.nix
> @@ -0,0 +1,146 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  meta = with stdenv.lib; {
> +    description = "AMDGPU-PRO drivers";
> +    homepage =  http://support.amd.com/en-us/kb-articles/Pages/AMDGPU-PRO-Beta-Driver-for-Vulkan-Release-Notes.aspx ;
> +    license = licenses.unfree;
> +    platforms = platforms.linux;
> +    hydraPlatforms = [];

Better drop the `hydraPlatforms` line, unless there's some other reason than `license`. Hydra does license filtering by itself.
