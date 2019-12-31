From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_when_building_a_layered_docker_image,_ignore_it?= =?utf-8?q?_if_tar_encounters_cha=E2=80=A6?=
Date: Tue, 31 Dec 2019 08:44:54 +0000
Message-ID: <75911.rc362171995@nixpkgs.nixlore.dev>
In-Reply-To: <75911.patch.3be767593b69@nixpkgs.nixlore.dev>
References: <75911@nixpkgs.nixlore.dev> <75911.patch.3be767593b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75911#discussion_r362171995
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/store-path-to-layer.sh b/pkgs/build-support/docker/store-path-to-layer.sh
> @@ -5,16 +5,43 @@ set -eu
> [...]
> +# if we use the absolute path of /nix/store/123-pkg
> +# and something new it added to the nix store while tar
> +# is running, it will detect a change to /nix/store and
> +# fail. Instead, if we cd into the nix store and copy
> +# the relative nix store path, tar will ignore changes
> +# to /nix/store. In order to create the correct structure
> +# in the tar file, we transform the relative nix store
> +# path to the absolute store path

```suggestion
# path to the absolute store path.
```
