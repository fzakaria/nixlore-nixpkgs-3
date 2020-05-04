From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/make-ext4-fs: use mkfs.ext4 instead of cptofs
Date: Mon, 04 May 2020 17:48:06 +0000
Message-ID: <82718.rc419614610@nixpkgs.nixlore.dev>
In-Reply-To: <82718.rc419612046@nixpkgs.nixlore.dev>
References: <82718@nixpkgs.nixlore.dev> <82718.rc419612046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82718#discussion_r419614610
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-ext4-fs.nix b/nixos/lib/make-ext4-fs.nix
> @@ -37,32 +37,28 @@ pkgs.stdenv.mkDerivation {
> [...]
> +
> +      # Also include a manifest of the closures in a format suitable for nix-store --load-db
> +      cp ${sdClosureInfo}/registration ./rootImage/nix-path-registration
> +
> +      echo "copying store paths for image..."
> +      cp -a $(cat ${sdClosureInfo}/store-paths) -t ./rootImage/nix/store/
> +
> +      echo "copying files for image..."

I have no idea, this is copypaste from old version. Should i remove this line? It's not really informative.
