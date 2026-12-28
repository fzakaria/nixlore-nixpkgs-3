From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytest-forked: fix with pytest 9.2
Date: Mon, 28 Dec 2026 20:12:47 +0000
Message-ID: <608455.rc5078348018@nixpkgs.nixlore.dev>
In-Reply-To: <608455.patch.983154c8b786@nixpkgs.nixlore.dev>
References: <608455@nixpkgs.nixlore.dev> <608455.patch.983154c8b786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608455#discussion_r5078348018
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228201247.gutYNb66W4HtXkGFCkPiaTzx9c6YTLNQgT8FHoI79W0@z>

> diff --git a/pkgs/development/python-modules/pytest-forked/default.nix b/pkgs/development/python-modules/pytest-forked/default.nix
> @@ -21,15 +22,21 @@ buildPythonPackage (finalAttrs: {
>      hash = "sha256-RPuJAukcfVjZHZQ+a/bxADhY3BJKmSe3S/6eHUG3kYQ=";
>    };
>  
> +  patches = [
> +    # https://github.com/pytest-dev/pytest-forked/pull/112
> +    (fetchpatch {
> +      url = "https://github.com/pytest-dev/pytest-forked/commit/011c39af6f9adc26ef2881d97b2df7bc77f3ab7d.patch";

Patches from unmerged PRs must be vendored.
