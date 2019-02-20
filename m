From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: doc: include all modules in manual generation
Date: Wed, 20 Feb 2019 08:33:56 +0000
Message-ID: <56020.rc258377503@nixpkgs.nixlore.dev>
In-Reply-To: <56020.patch.2e75a7b51658@nixpkgs.nixlore.dev>
References: <56020@nixpkgs.nixlore.dev> <56020.patch.2e75a7b51658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56020#discussion_r258377503
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
> @@ -1,11 +1,13 @@
> [...]
>  
>  with lib;
>  
>  let
>  
>    cfg = config.documentation;
>  
> +  manualModules = baseModules ++ optionals cfg.nixos.includeAllModules (extraModules ++ modules);

This ignores `pkgsModule` module. Why ignore that?
