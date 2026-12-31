From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: allow setting metadata to check
Date: Thu, 31 Dec 2026 18:02:09 +0000
Message-ID: <609849.rc5111538936@nixpkgs.nixlore.dev>
In-Reply-To: <609849.patch.abb0985dd8c9@nixpkgs.nixlore.dev>
References: <609849@nixpkgs.nixlore.dev> <609849.patch.abb0985dd8c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609849#discussion_r5111538936
X-GitHub-Login: dotlambda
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

What's a situation in which the version would have to be overridden?
