From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cri-o, buildah: add wrappers
Date: Mon, 25 May 2020 01:15:32 +0000
Message-ID: <86637.rc429697100@nixpkgs.nixlore.dev>
In-Reply-To: <86637.patch.1742309dc088@nixpkgs.nixlore.dev>
References: <86637@nixpkgs.nixlore.dev> <86637.patch.1742309dc088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86637#discussion_r429697100
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1369,7 +1369,8 @@ in
>  
>    btfs = callPackage ../os-specific/linux/btfs { };
>  
> -  buildah = callPackage ../development/tools/buildah { };
> +  buildah = callPackage ../development/tools/buildah/wrapper.nix { };
> +  buildah-unwrapped = callPackage ../development/tools/buildah { };

Do we need to expose the unwrapped version?
