From: "thanegill" <thanegill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] esphome: 2026.12.1 -> 2026.12.3
Date: Wed, 30 Dec 2026 18:05:55 +0000
Message-ID: <606713.rc5101366835@nixpkgs.nixlore.dev>
In-Reply-To: <606713.rc5096865719@nixpkgs.nixlore.dev>
References: <606713@nixpkgs.nixlore.dev> <606713.rc5096865719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606713#discussion_r5101366835
X-GitHub-Login: thanegill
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

We haven't had an automated esphome PR since the device builder rewrite, the last automated one was #537874. The bot has picked betas since September ([2026.9.0b1](https://nixpkgs-update-logs.nixos.org/esphome/2026-09-04.log), [2026.12.0b3](https://nixpkgs-update-logs.nixos.org/esphome/2026-12-13.log)), but they failed to build, so it never opened a PR.
