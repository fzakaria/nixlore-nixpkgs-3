From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Some performance optimizations to dockerTools.build{,Layered}Image
Date: Tue, 19 May 2020 08:29:02 +0000
Message-ID: <87154.rc427122128@nixpkgs.nixlore.dev>
In-Reply-To: <87154.rc423580682@nixpkgs.nixlore.dev>
References: <87154@nixpkgs.nixlore.dev> <87154.rc423580682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87154#discussion_r427122128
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

wow... ok. Thanks for explanations!
