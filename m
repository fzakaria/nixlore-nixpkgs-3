From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireguard-tools, wireguard-go: add update scripts, wireguard-go: 0.0.20181222 -> 0.0.20190517
Date: Sat, 01 Jun 2019 20:55:03 +0000
Message-ID: <62432.rc289618120@nixpkgs.nixlore.dev>
In-Reply-To: <62432.patch.24818b25b0e6@nixpkgs.nixlore.dev>
References: <62432@nixpkgs.nixlore.dev> <62432.patch.24818b25b0e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62432#discussion_r289618120
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wireguard-go/update.sh b/pkgs/tools/networking/wireguard-go/update.sh
> @@ -0,0 +1,15 @@
> [...]
> +set -eu -o pipefail
> +
> +readonly BASEDIR="$(dirname $(readlink -f $0))"
> +
> +version="$(curl -sL https://build.wireguard.com/distros.txt | sed -n 's/^upstream\tgo\t\([^\t]\+\)\t.*/\1/p')"
> +update-source-version wireguard-go "$version"
> +
> +vgo2nix -dir $(nix-build -A wireguard-go.src) -outfile $PWD/pkgs/tools/networking/wireguard-go/deps.nix

I'm not sure if it's right to assume `$PWD` to be like this, or if there's a better way to do it -  I couldn't find a good example for that. /cc @jtojnar
