From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/make-ext4-fs: more efficient store maker
Date: Mon, 24 Dec 2018 17:41:09 +0000
Message-ID: <52760.rc243849180@nixpkgs.nixlore.dev>
In-Reply-To: <52760.patch.2f0c495c316c@nixpkgs.nixlore.dev>
References: <52760@nixpkgs.nixlore.dev> <52760.patch.2f0c495c316c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52760#discussion_r243849180
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-ext4-fs.nix b/nixos/lib/make-ext4-fs.nix
> @@ -38,47 +39,11 @@ pkgs.stdenv.mkDerivation {
> [...]
> -      # filesystem first. Likewise the intermediate directories must already exist (using `find`
> -      # handles that for us). And when setting the file's permissions, the inode type flags (__S_IFDIR,
> -      # __S_IFREG) need to be set as well.
>        (
>          echo write nix-path-registration nix-path-registration
>          echo mkdir nix
>          echo cd /nix
>          echo mkdir store

Can we also get rid of that glorified `cp ${sdClosureInfo}/registration [img]/nix-path-registration` and `mkdir -p [img]/nix/store` using lkl?

If so, it would remove the need to go through `debugfs` altogether, which would be even better.
