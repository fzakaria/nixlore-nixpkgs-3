From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_when_building_a_layered_docker_image,_ignore_it?= =?utf-8?q?_if_tar_encounters_cha=E2=80=A6?=
Date: Tue, 31 Dec 2019 08:42:04 +0000
Message-ID: <75911.rc362171611@nixpkgs.nixlore.dev>
In-Reply-To: <75911.patch.3be767593b69@nixpkgs.nixlore.dev>
References: <75911@nixpkgs.nixlore.dev> <75911.patch.3be767593b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75911#discussion_r362171611
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -625,7 +624,22 @@ rec {
> [...]
>  
>          echo "Cooking the image..."
> -        tar -C image --dereference --hard-dereference --sort=name --mtime="@$SOURCE_DATE_EPOCH" --owner=0 --group=0  --mode=a-w --xform s:'^./':: -c . | pigz -nT > $out
> +        # tar exits with an exit code of 1 if files changed while it was
> +        # reading them. it considers a change in the number of hard links
> +        # to be a "change", which can cause this to fail if images are being
> +        # built concurrently and auto-optimise-store is turned on. since
> +        # know the contents of these files will not change, we can reasonably

```suggestion
        # the contents of these files will not change, we can reasonably
```
