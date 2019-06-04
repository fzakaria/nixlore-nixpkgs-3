From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Amazon Images for Aarch64
Date: Tue, 04 Jun 2019 16:32:13 +0000
Message-ID: <62042.rc290387182@nixpkgs.nixlore.dev>
In-Reply-To: <62042.rc290350977@nixpkgs.nixlore.dev>
References: <62042@nixpkgs.nixlore.dev> <62042.rc290350977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62042#discussion_r290387182
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/ec2/create-amis.sh b/nixos/maintainers/scripts/ec2/create-amis.sh
> @@ -1,279 +1,258 @@
> [...]
> +# https://docs.aws.amazon.com/vm-import/latest/userguide/vmimport-image-import.html
> +
> +# set -x
> +set -euo pipefail
> +
> +# configuration
> +state_dir=/home/deploy/amis/ec2-images
> +home_region=us-west-2

It's in `eu-west-1` (or `EU` if it needs the old S3 location constraint).
