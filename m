From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/make-ext4-fs: use mkfs.ext4 instead of cptofs
Date: Mon, 29 Jun 2020 04:36:59 +0000
Message-ID: <82718.rc446767448@nixpkgs.nixlore.dev>
In-Reply-To: <82718.patch.9ac1ab10c963@nixpkgs.nixlore.dev>
References: <82718@nixpkgs.nixlore.dev> <82718.patch.9ac1ab10c963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82718#discussion_r446767448
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-ext4-fs.nix b/nixos/lib/make-ext4-fs.nix
> @@ -37,32 +37,27 @@ pkgs.stdenv.mkDerivation {
> [...]
> -      storePaths=$(cat ${sdClosureInfo}/store-paths)
> +      echo "Preparing store paths for image..."
> +
> +      # Create nix/store before copying path
> +      mkdir -p ./rootImage/nix/store
> +
> +      xargs -I % cp -a % -t ./rootImage/nix/store/ < ${sdClosureInfo}/store-paths
> +      cp -a ./files/* -t ./rootImage/

--reflink=auto?
