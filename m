From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] appimage-run: unify appimageTools and appimage-run
Date: Mon, 09 Mar 2020 10:59:37 +0000
Message-ID: <81833.rc389590036@nixpkgs.nixlore.dev>
In-Reply-To: <81833.rc389584223@nixpkgs.nixlore.dev>
References: <81833@nixpkgs.nixlore.dev> <81833.rc389584223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81833#discussion_r389590036
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/appimage/appimage-exec.sh b/pkgs/build-support/appimage/appimage-exec.sh
> @@ -0,0 +1,142 @@
> [...]
> +unpack() {
> +  local src=$1
> +  local out=$2
> +  local appimageSignature=""
> +  local appimageType=0
> +
> +  # https://github.com/AppImage/libappimage/blob/ca8d4b53bed5cbc0f3d0398e30806e0d3adeaaab/src/libappimage/utils/MagicBytesChecker.cpp#L45-L63
> +  eval "$(r2 "$src" -nn -Nqc "p8j 3 @ 8" |

yes and it could be done with hexdump or xdd or dd. but here there is a homogeneity with r2+jq for carving elf file by design choice.
