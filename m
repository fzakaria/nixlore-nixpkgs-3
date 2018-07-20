From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch-shebangs: respect cross compilation
Date: Fri, 20 Jul 2018 15:36:35 +0000
Message-ID: <43833.rc204084993@nixpkgs.nixlore.dev>
In-Reply-To: <43833.rc203920161@nixpkgs.nixlore.dev>
References: <43833@nixpkgs.nixlore.dev> <43833.rc203920161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43833#discussion_r204084993
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
> @@ -35,14 +35,27 @@ patchShebangs() {
> [...]
>              fi
> -            newPath="$(command -v "$(basename "$oldPath")" || true)"
> +
> +            (
> +                if [ -n "$strictDeps" ] && [[ "$f" = /nix/store/* ]]; then
> +                    PATH="$HOST_PATH"
> +                fi
> +                newPath="$(command -v "$(basename "$oldPath")" || true)"

The hardcoding may be necessary for back compat - but I agree that we will probably need a way to be specific about what we are targeting with patchShebangs. Something like an optional offset argument.
