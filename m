From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Generalize notion of arch-dependent modules
Date: Wed, 31 May 2017 21:25:11 +0000
Message-ID: <26287.rc119477832@nixpkgs.nixlore.dev>
In-Reply-To: <26287.patch.6360b80e0979@nixpkgs.nixlore.dev>
References: <26287@nixpkgs.nixlore.dev> <26287.patch.6360b80e0979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26287#discussion_r119477832
X-GitHub-Login: nbp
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

`pkgs` is provided as argument of the module, why do you need a function here?
