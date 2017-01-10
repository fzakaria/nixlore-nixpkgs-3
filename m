From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdeWrapper: postpone /share linking till final buildEnv
Date: Tue, 10 Jan 2017 02:22:43 +0000
Message-ID: <21771.rc95289749@nixpkgs.nixlore.dev>
In-Reply-To: <21771.rc95267184@nixpkgs.nixlore.dev>
References: <21771@nixpkgs.nixlore.dev> <21771.rc95267184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21771#discussion_r95289749
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kde-frameworks/kde-wrapper.nix b/pkgs/development/libraries/kde-frameworks/kde-wrapper.nix
> @@ -61,13 +61,9 @@ stdenv.mkDerivation {
> [...]
> -
> +    mkdir -p "$out/nix-support"
>      for drv in $unwrapped; do
> -        if [ -a "$drv/nix-support/propagated-user-env-packages" ]; then
> -            mkdir -p "$out/nix-support"
> -            cat "$drv/nix-support/propagated-user-env-packages" >> "$out/nix-support/propagated-user-env-packages"
> -        fi
> +        echo "$drv" >> "$out/nix-support/propagated-user-env-packages"

It turns out that `buildEnv` automatically ignores collisions involving `propagatedUserEnvPkgs`, so this is all fine!
