From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: improve reproducibility of layers
Date: Sun, 16 Apr 2017 16:47:54 +0000
Message-ID: <24947.rc111687425@nixpkgs.nixlore.dev>
In-Reply-To: <24947.patch.5ca1646bb040@nixpkgs.nixlore.dev>
References: <24947@nixpkgs.nixlore.dev> <24947.patch.5ca1646bb040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24947#discussion_r111687425
X-GitHub-Login: benley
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

I think technically `@0` is the unix epoch, but as long as it's consistent this ought to be fine
