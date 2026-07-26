From: "crimeminister" <crimeminister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eca: init at 0.173.1
Date: Sun, 26 Jul 2026 03:33:59 +0000
Message-ID: <479537.rc3651655981@nixpkgs.nixlore.dev>
In-Reply-To: <479537.rc3650433946@nixpkgs.nixlore.dev>
References: <479537@nixpkgs.nixlore.dev> <479537.rc3650433946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479537#discussion_r3651655981
X-GitHub-Login: crimeminister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260726033359.he1LMzVm7DcCex1M7xQYIs2uQkJ13VoH2gOZ1JCcQh8@z>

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

We don't! Removed.
