From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eca: init at 0.173.1
Date: Sat, 25 Jul 2026 15:37:10 +0000
Message-ID: <479537.rc3650433946@nixpkgs.nixlore.dev>
In-Reply-To: <479537.patch.c4b821176adf@nixpkgs.nixlore.dev>
References: <479537@nixpkgs.nixlore.dev> <479537.patch.c4b821176adf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479537#discussion_r3650433946
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260725153710.7KYL1kLo9_BM3H2p_VZhKu1Xs0Mww6_5Tn9tkyjPX2o@z>

> diff --git a/pkgs/by-name/ec/eca/package.nix b/pkgs/by-name/ec/eca/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  ];
> +
> +  passthru.updateScript = writeScript "update-eca" ''
> +    #!/usr/bin/env nix-shell
> +    #!nix-shell -i bash -p curl common-updater-scripts gnused jq nix
> +
> +    set -eu -o pipefail
> +    source "${stdenvNoCC}/setup"

Why do we need the stdenv?
