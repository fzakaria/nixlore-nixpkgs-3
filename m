From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dockerTools: split raw and cooked images
Date: Tue, 17 Dec 2019 19:22:49 +0000
Message-ID: <75810.rc358981943@nixpkgs.nixlore.dev>
In-Reply-To: <75810.rc358966490@nixpkgs.nixlore.dev>
References: <75810@nixpkgs.nixlore.dev> <75810.rc358966490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75810#discussion_r358981943
X-GitHub-Login: tomberek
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

I ran into some problems using skopeo for this purpose related to it expecting Image Manifest V 2, Schema 2. We're using an older schema. But that is/was the goal.
