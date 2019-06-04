From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Amazon Images for Aarch64
Date: Tue, 04 Jun 2019 15:14:31 +0000
Message-ID: <62042.rc290350977@nixpkgs.nixlore.dev>
In-Reply-To: <62042.patch.84742e22934d@nixpkgs.nixlore.dev>
References: <62042@nixpkgs.nixlore.dev> <62042.patch.84742e22934d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62042#discussion_r290350977
X-GitHub-Login: thefloweringash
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

I can't tell the home region of the `nixos-amis` bucket, this is probably wrong.
