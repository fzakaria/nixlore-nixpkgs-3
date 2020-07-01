From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/make-ext4-fs: use mkfs.ext4 instead of cptofs
Date: Wed, 01 Jul 2020 08:36:53 +0000
Message-ID: <82718.rc448207757@nixpkgs.nixlore.dev>
In-Reply-To: <82718.rc447983889@nixpkgs.nixlore.dev>
References: <82718@nixpkgs.nixlore.dev> <82718.rc447983889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82718#discussion_r448207757
X-GitHub-Login: misuzu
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
> +      xargs -I % cp -a --reflink=auto % -t ./rootImage/nix/store/ < ${sdClosureInfo}/store-paths
> +      cp -a --reflink=auto ./files/* -t ./rootImage/

Done!
