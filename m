From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Google clasp
Date: Tue, 20 Aug 2019 07:53:47 +0000
Message-ID: <43376.rc315551454@nixpkgs.nixlore.dev>
In-Reply-To: <43376.rc314977154@nixpkgs.nixlore.dev>
References: <43376@nixpkgs.nixlore.dev> <43376.rc314977154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43376#discussion_r315551454
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/google-clasp/generate.sh b/pkgs/development/misc/google-clasp/generate.sh
> @@ -0,0 +1,9 @@
> [...]
> +#! nix-shell -i bash -p nodePackages.node2nix
> +
> +set -eu -o pipefail
> +
> +exec node2nix --nodejs-10 \
> +    -i node-packages.json -o node-packages.nix \
> +    -c google-clasp.nix \
> +     --no-copy-node-env -e ../../../development/node-packages/node-env.nix

thanks for references. My thinking was that this creates non obvious coupling between what appears as unrelated modules. Anyway this is not really up to me to decide so unless someone more experienced comes in and gives definite answer I would keep it as is.
