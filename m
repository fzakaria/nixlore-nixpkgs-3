From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dockerTools: split raw and cooked images
Date: Tue, 17 Dec 2019 18:51:02 +0000
Message-ID: <75810.rc358966490@nixpkgs.nixlore.dev>
In-Reply-To: <75810.patch.8b04b2b6281b@nixpkgs.nixlore.dev>
References: <75810@nixpkgs.nixlore.dev> <75810.patch.8b04b2b6281b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75810#discussion_r358966490
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -820,10 +870,9 @@ rec {
> [...]
>          chmod -R a-w image
>  
> -        echo "Cooking the image..."
> -        tar -C image --hard-dereference --sort=name --mtime="@$SOURCE_DATE_EPOCH" --owner=0 --group=0 --xform s:'^./':: -c . | pigz -nT > $out
> -
>          echo "Finished."
> +        echo "To cook and load:"
> +        printf "\e[32m%s\e[0m" 'tar -C result/image --dereference --hard-dereference --sort=name --mtime="1" --owner=0 --group=0 --mode=a-w --xform s:'^./':: -c . | docker load'

More of an idea but this should also work nicely:
```sh
skopeo copy dir:./result/image docker-daemon://image-name:tag-name
```
Skopeo requires to pass the image-name and tag-name to the destination so those could be extracted from the result as well.
