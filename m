From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] node updater improvements
Date: Wed, 29 Jan 2020 21:12:05 +0000
Message-ID: <70974.rc372631882@nixpkgs.nixlore.dev>
In-Reply-To: <70974.patch.87376ab002dd@nixpkgs.nixlore.dev>
References: <70974@nixpkgs.nixlore.dev> <70974.patch.87376ab002dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70974#discussion_r372631882
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/generate.sh b/pkgs/development/node-packages/generate.sh
> @@ -1,10 +1,15 @@
> [...]
> +#! nix-shell shell-generate.nix -i bash
>  set -eu -o pipefail
>  
> -rm -f node-env.nix
> -node2nix --nodejs-10 -i node-packages-v10.json -o node-packages-v10.nix -c composition-v10.nix
> -node2nix --nodejs-12 -i node-packages-v12.json -o node-packages-v12.nix -c composition-v12.nix
> -node2nix --nodejs-13 -i node-packages-v13.json -o node-packages-v13.nix -c composition-v13.nix
> +cd "$NODE_NIXPKGS_PATH/pkgs/development/node-packages"

Did you know you can have the current path in nix?

`let here = toString ./.;`

You don’t have to do any tmpdir/cd magic, just use `here` as an absolute path.
