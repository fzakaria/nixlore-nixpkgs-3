From: "timclassic" <timclassic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: improve reproducibility of layers
Date: Sun, 16 Apr 2017 17:03:28 +0000
Message-ID: <24947.rc111687720@nixpkgs.nixlore.dev>
In-Reply-To: <24947.rc111687425@nixpkgs.nixlore.dev>
References: <24947@nixpkgs.nixlore.dev> <24947.rc111687425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24947#discussion_r111687720
X-GitHub-Login: timclassic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -209,7 +209,7 @@ rec {
>  
>        postMount = ''
>          echo "Packing raw image..."
> -        tar -C mnt --mtime=0 -cf $out .
> +        tar -C mnt --mtime='@1' -cf $out .

I chose `'@1'` since I duplicated the method found at [nixos/lib/make-system-tarball.sh line 57](https://github.com/NixOS/nixpkgs/blob/1b1b9816fc0d90d835661c845bd8ae041290c087/nixos/lib/make-system-tarball.sh#L57).  I have nothing against using `'@0'` if desired.

Perhaps I didn't go far enough and should have also included `--sort=name`?
