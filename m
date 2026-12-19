From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpkg: simplify src fetching with postCheckout
Date: Sat, 19 Dec 2026 17:05:42 +0000
Message-ID: <603624.rc4988949168@nixpkgs.nixlore.dev>
In-Reply-To: <603624.patch.2529d65373f6@nixpkgs.nixlore.dev>
References: <603624@nixpkgs.nixlore.dev> <603624.patch.2529d65373f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603624#discussion_r4988949168
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dpkg/package.nix b/pkgs/by-name/dp/dpkg/package.nix
> @@ -26,16 +26,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    postFetch = ''
> +    postCheckout = ''
>        pushd $out
>        git checkout HEAD -- scripts/t/Dpkg_BuildTree.t
>        mv scripts/t/Dpkg_BuildTree.t scripts/t/Dpkg_BuildTreeC.t
> -      substituteInPlace scripts/Makefile.am --replace-fail t/Dpkg_BuildTree.t t/Dpkg_BuildTreeC.t
> -      substituteInPlace scripts/Makefile.in --replace-fail t/Dpkg_BuildTree.t t/Dpkg_BuildTreeC.t
> +      sed -i 's|t/Dpkg_BuildTree\.t|t/Dpkg_BuildTreeC\.t|g' -- scripts/Makefile.am scripts/Makefile.in

Why replace `substituteInPlace` with `sed`?
