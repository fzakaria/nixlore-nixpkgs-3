From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages: minor cleanups
Date: Wed, 18 Mar 2020 19:43:59 +0000
Message-ID: <82870.rc394596976@nixpkgs.nixlore.dev>
In-Reply-To: <82870.patch.b812a723f508@nixpkgs.nixlore.dev>
References: <82870@nixpkgs.nixlore.dev> <82870.patch.b812a723f508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82870#discussion_r394596976
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/generate-node-packages.sh b/pkgs/development/compilers/elm/packages/generate-node-packages.sh
> @@ -1,10 +1,12 @@
> [...]
> +ROOT="$(realpath "$(dirname -- "$(readlink -f -- "${BASH_SOURCE[0]}")")"/../../../../..)"
>  
>  set -eu -o pipefail
>  
>  rm -f node-env.nix
> -node2nix --nodejs-10 \
> +$(nix-build $ROOT -A nodePackages.node2nix --no-out-link)/bin/node2nix \
> +    --nodejs-10 \

these are the important changes
