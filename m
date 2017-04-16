From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: improve reproducibility of layers
Date: Sun, 16 Apr 2017 16:50:05 +0000
Message-ID: <24947.rc111687478@nixpkgs.nixlore.dev>
In-Reply-To: <24947.rc111687425@nixpkgs.nixlore.dev>
References: <24947@nixpkgs.nixlore.dev> <24947.rc111687425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24947#discussion_r111687478
X-GitHub-Login: adnelson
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

I'm not familiar with this notation; I think a comment explaining it would be helpful.
