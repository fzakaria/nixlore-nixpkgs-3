From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Google clasp
Date: Tue, 20 Aug 2019 08:17:44 +0000
Message-ID: <43376.rc315561065@nixpkgs.nixlore.dev>
In-Reply-To: <43376.rc314977154@nixpkgs.nixlore.dev>
References: <43376@nixpkgs.nixlore.dev> <43376.rc314977154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43376#discussion_r315561065
X-GitHub-Login: Ma27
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

IIRC we use a single node2nix in nixpkgs (hence the same node-env.nix) for everything, so this should be fine IMHO.
In the end we already have a lot of large diffs because of that, so I'd prefer to use the node-env.nix we already have **unless** we encounter issues that can be resolved by committing another one : )
