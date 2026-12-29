From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blint: 4.0.1 -> 4.2.2
Date: Tue, 29 Dec 2026 12:16:09 +0000
Message-ID: <608839.rc5085637575@nixpkgs.nixlore.dev>
In-Reply-To: <608839.patch.cd2b1faa559a@nixpkgs.nixlore.dev>
References: <608839@nixpkgs.nixlore.dev> <608839.patch.cd2b1faa559a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608839#discussion_r5085637575
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229121609.dFws-LgZ8-2vsgEmSZ2PSYoIddL5vvh1Dmjm4u9MTuI@z>

> diff --git a/pkgs/by-name/bl/blint/package.nix b/pkgs/by-name/bl/blint/package.nix
> @@ -39,6 +42,15 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      oras
>      orjson
>      packageurl-python
> +    # blint >= 4.2.2 requires pyelftools >= 0.33 for DWARF 5 normalization
> +    # Requires https://github.com/NixOS/nixpkgs/pull/608833
> +    (pyelftools.overridePythonAttrs (old: {

overrideAttrs like this is usually avoided, so this pr can be rebased when https://github.com/NixOS/nixpkgs/pull/608833 lands in master.
