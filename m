From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: allow setting metadata to check
Date: Sat, 02 Jan 2027 13:29:37 +0000
Message-ID: <609849.rc5122579764@nixpkgs.nixlore.dev>
In-Reply-To: <609849.rc5111538936@nixpkgs.nixlore.dev>
References: <609849@nixpkgs.nixlore.dev> <609849.rc5111538936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609849#discussion_r5122579764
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

Fair! But that code then goes on to explain how to handle the case where there's a mismatch, so clearly a mismatch is something that's considered possible and something to plan for, and I don't see why patching the code is the only possible appropriate solution.

https://github.com/NixOS/nixpkgs/blob/d04121d1ce553f08b195e21db009f1df6fd3d683/pkgs/development/interpreters/python/hooks/python-metadata-check-hook-compare.py#L18-L20

Broadly, I'm wary of assuming we've considered all possible edge cases. I don't think allowing an escape route for an edge case we haven't thought of is inherently unreasonable. Is it possible, e.g., for a Python project to start its version number with a letter, or to use a numeric system that doesn't use Arabic numerals?

That all being said, I'm not desperate to have this option; the thing that I'm most interested in is being able to override using the pname as the default name to check against.
