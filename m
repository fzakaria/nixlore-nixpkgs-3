From: "purefn" <purefn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_when_building_a_layered_docker_image,_ignore_it?= =?utf-8?q?_if_tar_encounters_cha=E2=80=A6?=
Date: Thu, 26 Dec 2019 19:19:51 +0000
Message-ID: <75911.rc361516974@nixpkgs.nixlore.dev>
In-Reply-To: <75911.rc361297746@nixpkgs.nixlore.dev>
References: <75911@nixpkgs.nixlore.dev> <75911.rc361297746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75911#discussion_r361516974
X-GitHub-Login: purefn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/store-path-to-layer.sh b/pkgs/build-support/docker/store-path-to-layer.sh
> @@ -5,16 +5,29 @@ set -eu
> [...]
> +
> +n=$(basename "$storePath")
> +tar -C /nix/store -rpf "$layerPath/layer.tar" \
> +    --hard-dereference --sort=name \
>      --mtime="@$SOURCE_DATE_EPOCH" \
> -    --owner=0 --group=0 "$@"
> +    --owner=0 --group=0 \
> +    --transform="s,$n,/nix/store/$n," \

You are correct that `tar` does not create entries for `/nix` and `/nix/store`. But even though it doesn't create those entries, it does still check if they are modified while it's running. I was able to force `tar` to fail in this way by running a `nix build` of a bunch of packages and at the same time running 

```
tar -cf test.tar /nix/store/vs7zapqwngylvpydpv5dg3gk1va8dj8w-bash-interactive-4.4-p23
```

repeatedly.
