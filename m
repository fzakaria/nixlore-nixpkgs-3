From: "karlbeecken" <karlbeecken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] esphome: 2026.12.1 -> 2026.12.3
Date: Wed, 30 Dec 2026 10:21:40 +0000
Message-ID: <606713.rc5096865719@nixpkgs.nixlore.dev>
In-Reply-To: <606713.patch.e34e565ddfa5@nixpkgs.nixlore.dev>
References: <606713@nixpkgs.nixlore.dev> <606713.patch.e34e565ddfa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606713#discussion_r5096865719
X-GitHub-Login: karlbeecken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/esphome/package.nix b/pkgs/by-name/es/esphome/package.nix
> @@ -194,10 +195,16 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
>    ];
>  
>    passthru = {
>      tests = { inherit (nixosTests) esphome; };
> +    updateScript = nix-update-script {
> +      # Only match releases, not betas such as 2026.12.0b1
> +      extraArgs = [ "--version-regex=^([0-9.]+)$" ];
> +    };

is this a new issue? don't remember automatic PRs for betas
