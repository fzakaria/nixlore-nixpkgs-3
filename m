From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Some performance optimizations to dockerTools.build{,Layered}Image
Date: Tue, 12 May 2020 23:04:40 +0000
Message-ID: <87154.rc424082882@nixpkgs.nixlore.dev>
In-Reply-To: <87154.rc423580682@nixpkgs.nixlore.dev>
References: <87154@nixpkgs.nixlore.dev> <87154.rc423580682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87154#discussion_r424082882
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/store-path-to-layer.sh b/pkgs/build-support/docker/store-path-to-layer.sh
> @@ -11,39 +11,35 @@ echo "Creating layer #$layerNumber for $@"
> [...]
> -      --transform="s,$n,/nix/store/$n," \
> -      $n
> -done
> -
> -# Compute a checksum of the tarball.
> -tarhash=$(tarsum < $layerPath/layer.tar)
> +      --transform 's,^nix(/|$),/nix/,' \
> +      --transform 's,^[^/],/nix/store/\0,rS' |

> it seems my sed powers are now powerful enough ;)

I think that's only because they're `tar`'s variant of `sed` :).

> what is the purpose of ^[^/]? Why ^ is not sufficient?

The transforms get applied one after another, and since the first one converts `^nix` to `^/nix`, I had to make sure that the second transform won't match to that. Otherwise that `nix/` directory at the root would become `/nix/store/nix`. 

> I also don't understand why rS flags are added? What is the default behavior, especially regarding the r flag?

The previous code was only replacing the exact store path(`s,$n,/nix/store/$n`), but since we now archive multiple paths at the same time, we need to prepend `/nix/store` to everything. But turns out those transformations are applied to symlink targets too, and even when they are relative (eg. `...libpng.so.1 -> libpng.so` would become `...libpng.so.1 -> /nix/store/libpng.so`). That `S` flag disables transforming the symlinks. However, just setting `S` overrides _all_ of the default flags(`rsh` is the default), so it doesn't apply the transformations to the regular files either. Only setting both `r` and `S` makes it so that the transformation is applied to regular files, but not to the symlinks. 

Here's the doc I used: https://www.gnu.org/software/tar/manual/html_section/tar_51.html
