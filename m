From: "ottidmes" <ottidmes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] configure the evaluation of modules in a modular way
Date: Wed, 12 Dec 2018 01:44:27 +0000
Message-ID: <51894.rc240857163@nixpkgs.nixlore.dev>
In-Reply-To: <51894.patch.699df31575e0@nixpkgs.nixlore.dev>
References: <51894@nixpkgs.nixlore.dev> <51894.patch.699df31575e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51894#discussion_r240857163
X-GitHub-Login: ottidmes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/eval-config.nix b/nixos/lib/eval-config.nix
> @@ -8,53 +8,46 @@
> [...]
>  , lib ? import ../../lib
> +, system ? builtins.currentSystem
> +, pkgs ? null
> +, check ? true
>  }:
>  
> -let extraArgs_ = extraArgs; pkgs_ = pkgs;
> -    extraModules = let e = builtins.getEnv "NIXOS_EXTRA_MODULE_PATH";

Although there is no need anymore for this environment variable, in theory at least, in practice people might still want to use it, so this should probably be kept somehow for backwards compatibility.
