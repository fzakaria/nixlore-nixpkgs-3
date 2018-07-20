From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch-shebangs: respect cross compilation
Date: Fri, 20 Jul 2018 15:39:09 +0000
Message-ID: <43833.rc204085774@nixpkgs.nixlore.dev>
In-Reply-To: <43833.rc203920161@nixpkgs.nixlore.dev>
References: <43833@nixpkgs.nixlore.dev> <43833.rc203920161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43833#discussion_r204085774
X-GitHub-Login: dezgeg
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

I mean you need to use `$NIX_STORE_DIR` or something.
