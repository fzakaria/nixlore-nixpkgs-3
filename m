From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.slixmpp: 1.17.0 -> 1.18.0
Date: Fri, 04 Dec 2026 17:47:43 +0000
Message-ID: <594621.rc4803572015@nixpkgs.nixlore.dev>
In-Reply-To: <594621.patch.a6137422df76@nixpkgs.nixlore.dev>
References: <594621@nixpkgs.nixlore.dev> <594621.patch.a6137422df76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594621#discussion_r4803572015
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204174743.Pp6Sy9rSHOjcjwyaL5seyuHN3e6bUF76Lux68fOTWko@z>

> diff --git a/pkgs/development/python-modules/aioharmony/default.nix b/pkgs/development/python-modules/aioharmony/default.nix
> @@ -24,6 +25,15 @@ buildPythonPackage (finalAttrs: {
>      hash = "sha256-Ry42MfXRII3mSXqpVekTdaUFPmk93rwlOXey8DZMARY=";
>    };
>  
> +  patches = [
> +    # https://github.com/Harmony-Libs/aioharmony/pull/162
> +    (fetchpatch {
> +      name = "slixmpp-1.18-compat.patch";
> +      url = "https://github.com/Harmony-Libs/aioharmony/pull/162/commits/a76d8ce5d44513436f0dc238334a38efd1982584.patch";

Please vendor that until the PR is merged.
