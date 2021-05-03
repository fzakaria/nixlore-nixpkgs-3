From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dockerTools: fix export
Date: Mon, 03 May 2021 20:50:15 +0000
Message-ID: <80068.rc625359364@nixpkgs.nixlore.dev>
In-Reply-To: <80068.patch.1a0edf135a30@nixpkgs.nixlore.dev>
References: <80068@nixpkgs.nixlore.dev> <80068.patch.1a0edf135a30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80068#discussion_r625359364
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -292,7 +296,7 @@ rec {
>  
>        postMount = ''
>          echo "Packing raw image..."
> -        tar -C mnt --hard-dereference --sort=name --mtime="@$SOURCE_DATE_EPOCH" -cf $out .
> +        tar -C mnt --hard-dereference --sort=name --mtime="@$SOURCE_DATE_EPOCH" -cf $out/layer.tar .

How about adding a `touch $out/layerTarAtRoot`, then using `if [ -e layerTarAtRoot ]` in the `runWithOverlay` to decide whether to move it to the root or not.
