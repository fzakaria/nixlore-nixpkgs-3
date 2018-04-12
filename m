From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildImage: add /nix/store with correct permissions
Date: Thu, 12 Apr 2018 11:40:22 +0000
Message-ID: <38837.rc181050906@nixpkgs.nixlore.dev>
In-Reply-To: <38837.patch.9751771c7320@nixpkgs.nixlore.dev>
References: <38837@nixpkgs.nixlore.dev> <38837.patch.9751771c7320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38837#discussion_r181050906
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -505,6 +505,12 @@ rec {
>          tar -rpf temp/layer.tar --hard-dereference --sort=name --mtime="@$SOURCE_DATE_EPOCH" \
>            --owner=0 --group=0 --no-recursion --files-from newFiles
>  
> +        # Append nix/store directory to the layer so that when the layer is loaded in the
> +        # image /nix/store has read permissions for non-root users.
> +        mkdir -p nix/store
> +        chmod -R 555 nix
> +        tar -rpf temp/layer.tar --mtime="@$SOURCE_DATE_EPOCH" --owner=0 --group=0 ./nix

This introduces code about the Nix store into `buildImage`, I think it's been agnostic about the content until this. I don't think everything which uses `buildImage` will necessarily use `/nix`. I'd prefer to keep references outside of this function.
