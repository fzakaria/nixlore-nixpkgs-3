From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gce/create-gce.sh: rewrite using nix-shell shebang and bash
Date: Thu, 13 Apr 2017 08:43:52 +0000
Message-ID: <24869.rc111338549@nixpkgs.nixlore.dev>
In-Reply-To: <24869.rc111336476@nixpkgs.nixlore.dev>
References: <24869@nixpkgs.nixlore.dev> <24869.rc111336476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24869#discussion_r111338549
X-GitHub-Login: Mic92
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

done
