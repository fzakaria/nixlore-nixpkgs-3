From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_when_building_a_layered_docker_image,_ignore_it?= =?utf-8?q?_if_tar_encounters_cha=E2=80=A6?=
Date: Wed, 25 Dec 2019 10:46:35 +0000
Message-ID: <75911.rc361297746@nixpkgs.nixlore.dev>
In-Reply-To: <75911.patch.3be767593b69@nixpkgs.nixlore.dev>
References: <75911@nixpkgs.nixlore.dev> <75911.patch.3be767593b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75911#discussion_r361297746
X-GitHub-Login: nlewo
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

I don't understand why this change would be required. If I remember well, tar doesn't create entries for the directories `/nix` and `/nix/store` in the tar archive. Since they are not explicitly created by tar, it doesn't read them and I don't see any issues here regarding these entries.
