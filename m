From: "michojel" <michojel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Google clasp
Date: Mon, 19 Aug 2019 06:42:33 +0000
Message-ID: <43376.rc315056992@nixpkgs.nixlore.dev>
In-Reply-To: <43376.rc314977154@nixpkgs.nixlore.dev>
References: <43376@nixpkgs.nixlore.dev> <43376.rc314977154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43376#discussion_r315056992
X-GitHub-Login: michojel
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

Two other occurrences:
- https://github.com/NixOS/nixpkgs/blob/0e296d5fcdaf32dd113e49738dfba6216c01a8da/pkgs/tools/package-management/nixui/generate.sh#L4
- https://github.com/NixOS/nixpkgs/blob/0e296d5fcdaf32dd113e49738dfba6216c01a8da/pkgs/tools/networking/airfield/deps.sh#L6

From my point of view, the less redundancy, the better.
