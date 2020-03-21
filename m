From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-appservice-slack: 1.0.2 -> 1.1.0
Date: Sat, 21 Mar 2020 09:08:21 +0000
Message-ID: <80730.rc395976142@nixpkgs.nixlore.dev>
In-Reply-To: <80730.rc395927802@nixpkgs.nixlore.dev>
References: <80730@nixpkgs.nixlore.dev> <80730.rc395927802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80730#discussion_r395976142
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-slack/generate-dependencies.sh b/pkgs/servers/matrix-synapse/matrix-appservice-slack/generate-dependencies.sh
> @@ -1,9 +1,10 @@
> [...]
>  #!/usr/bin/env nix-shell
>  #! nix-shell -i bash -p nodePackages.node2nix
>  
> -node2nix \
> -  --nodejs-10 \
> +ROOT="$(realpath "$(dirname -- "$(readlink -f -- "${BASH_SOURCE[0]}")")"/../../../..)"
> +
> +$(nix-build $ROOT -A  nodePackages.node2nix --no-out-link)/bin/node2nix \

Good point, resolved.
