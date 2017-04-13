From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gce/create-gce.sh: rewrite using nix-shell shebang and bash
Date: Thu, 13 Apr 2017 08:32:10 +0000
Message-ID: <24869.rc111336476@nixpkgs.nixlore.dev>
In-Reply-To: <24869.patch.c83b091ebe56@nixpkgs.nixlore.dev>
References: <24869@nixpkgs.nixlore.dev> <24869.patch.c83b091ebe56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24869#discussion_r111336476
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/gce/create-gce.sh b/nixos/maintainers/scripts/gce/create-gce.sh
> @@ -1,15 +1,27 @@
> [...]
> -BUCKET_NAME=${BUCKET_NAME:-nixos-images}
> -export NIX_PATH=nixpkgs=../../../..
> -export NIXOS_CONFIG=$(dirname $(readlink -f $0))/../../../modules/virtualisation/google-compute-image.nix
> -export TIMESTAMP=$(date +%Y%m%d%H%M)
> +set -euo pipefail
> +
> +DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
> +NIXPKGS_ROOT="$DIR/../../../../"

I think it's better to simply use `nixpkgs` from $NIX_PATH, similar to `nixos/maintainers/scripts/ec2/create-amis.sh`. I often need to tweak `create-amis.sh` temporarily (e.g. upload to one region first) but I do want to ensure that the Nixpkgs used to build the image corresponds cleanly to a channel, rather than my working directory. So I do `NIX_PATH=nixpkgs=channel:nixos-17.03 ./nixos/maintainers/scripts/ec2/create-amis.sh`.
