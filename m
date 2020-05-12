From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Some performance optimizations to dockerTools.build{,Layered}Image
Date: Tue, 12 May 2020 09:07:14 +0000
Message-ID: <87154.rc423580682@nixpkgs.nixlore.dev>
In-Reply-To: <87154.patch.f12346d49359@nixpkgs.nixlore.dev>
References: <87154@nixpkgs.nixlore.dev> <87154.patch.f12346d49359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87154#discussion_r423580682
X-GitHub-Login: nlewo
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

hm, it seems my `sed` powers are now powerful enough ;) 
- what is the purpose of `^[^/]`? Why `^` is not sufficient?
- I also don't understand why `rS` flags are added? What is the default behavior, especially regarding the `r` flag?
