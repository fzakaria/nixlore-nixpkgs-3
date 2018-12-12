From: "ottidmes" <ottidmes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] configure the evaluation of modules in a modular way
Date: Wed, 12 Dec 2018 01:39:50 +0000
Message-ID: <51894.rc240856281@nixpkgs.nixlore.dev>
In-Reply-To: <51894.patch.699df31575e0@nixpkgs.nixlore.dev>
References: <51894@nixpkgs.nixlore.dev> <51894.patch.699df31575e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51894#discussion_r240856281
X-GitHub-Login: ottidmes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -10,26 +10,20 @@ with lib.types;
>  
>  rec {
>  
> -  /* Evaluate a set of modules.  The result is a set of two
> +  evalModules = import ./eval-modules.nix;

This would equate the non-modular attributes allowed with that of `nixos/lib/eval-config.nix`. It should only allow the non-modular attributes of `evalModules` that were allowed before.
