From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update vulkan packages
Date: Wed, 07 Aug 2019 00:54:05 +0000
Message-ID: <66238.rc311331440@nixpkgs.nixlore.dev>
In-Reply-To: <66238.rc311327545@nixpkgs.nixlore.dev>
References: <66238@nixpkgs.nixlore.dev> <66238.rc311327545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66238#discussion_r311331440
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/spirv-headers/default.nix b/pkgs/development/libraries/spirv-headers/default.nix
> @@ -1,13 +1,14 @@
>  { stdenv, fetchFromGitHub, cmake }:
> +
>  stdenv.mkDerivation rec {
> -  name = "spirv-headers-${version}";
> -  version = "2019.1"; # spirv-tools version whose DEPS file calls for this commit
> +  pname = "spirv-headers";
> +  version = "1.4.1";

SPIRV-Headers is a different project developed by different people. Given that SPIRV-Tools goes out of its way to identify a *specific commit* that it relies on, not just a version number, I don't think we should presume to know better without an explicit guarantee from the maintainers.
