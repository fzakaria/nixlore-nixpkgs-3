From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Google clasp
Date: Sun, 18 Aug 2019 09:46:30 +0000
Message-ID: <43376.rc314977154@nixpkgs.nixlore.dev>
In-Reply-To: <43376.patch.fc72aae1ecd0@nixpkgs.nixlore.dev>
References: <43376@nixpkgs.nixlore.dev> <43376.patch.fc72aae1ecd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43376#discussion_r314977154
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

not sure if it's preferable to share node-env file this way or not. Can anyone more experienced clarify this?
