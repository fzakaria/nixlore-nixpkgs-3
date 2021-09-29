From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dockerTools: fix export
Date: Wed, 29 Sep 2021 07:38:31 +0000
Message-ID: <80068.rc718235641@nixpkgs.nixlore.dev>
In-Reply-To: <80068.rc625359364@nixpkgs.nixlore.dev>
References: <80068@nixpkgs.nixlore.dev> <80068.rc625359364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80068#discussion_r718235641
X-GitHub-Login: roberth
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

I've removed the conditionals by making fixing the original problem of `createEmptyImage` clutter in a better way.

Representing layers consistently doesn't really apply here.
