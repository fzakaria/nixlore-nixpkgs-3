From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Generalize notion of arch-dependent modules
Date: Wed, 31 May 2017 21:36:07 +0000
Message-ID: <26287.rc119480191@nixpkgs.nixlore.dev>
In-Reply-To: <26287.rc119477832@nixpkgs.nixlore.dev>
References: <26287@nixpkgs.nixlore.dev> <26287.rc119477832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26287#discussion_r119480191
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/system-libs.nix b/nixos/modules/config/system-libs.nix
> @@ -0,0 +1,114 @@
> [...]
> +{
> +  options = {
> +
> +    libraries = {
> +
> +      packages = mkOption {
> +        type = types.function types.attrs (types.listOf types.package);
> +        default = pkgs: [];

The idea is that this function returns needed packages from passed package set. So when we need 32-bit support we evaluate this function twice, first with `pkgs` and then with `pkgsi686Linux`, getting what we want.

EDIT: the same idea is used in `buildFHSEnv` -- you pass it a function that gets `pkgs` and returns needed packages, and it evaluates it once or twice with different archs depending on what you need.
