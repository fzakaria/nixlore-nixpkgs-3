From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: allow setting metadata to check
Date: Thu, 31 Dec 2026 18:15:31 +0000
Message-ID: <609849.rc5111645401@nixpkgs.nixlore.dev>
In-Reply-To: <609849.rc5111538936@nixpkgs.nixlore.dev>
References: <609849@nixpkgs.nixlore.dev> <609849.rc5111538936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609849#discussion_r5111645401
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/python-metadata-check-hook.sh b/pkgs/development/interpreters/python/hooks/python-metadata-check-hook.sh
> @@ -13,9 +13,9 @@ pythonMetadataCheckPhase() {
>      pythonMetadataCheckOutput=$python
>    fi
>    # shellcheck disable=SC2154
> -  local derivationPname="$pname"
> +  local derivationPname="${pythonMetadataCheckName:-"$pname"}"
>    # shellcheck disable=SC2154
> -  local derivationVersion="$version"
> +  local derivationVersion="${pythonMetadataCheckVersion:-"$version"}"

I have absolutely no idea, but it seemed more inconsistent to *not* provide a way to override it if needed.
