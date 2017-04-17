From: "timclassic" <timclassic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: improve reproducibility of layers
Date: Mon, 17 Apr 2017 02:40:36 +0000
Message-ID: <24947.rc111699620@nixpkgs.nixlore.dev>
In-Reply-To: <24947.rc111687425@nixpkgs.nixlore.dev>
References: <24947@nixpkgs.nixlore.dev> <24947.rc111687425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24947#discussion_r111699620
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

I'm testing with `SOURCE_DATE_EPOCH` now.  I'll push a new patch if all looks well.
