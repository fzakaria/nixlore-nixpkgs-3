From: "ottidmes" <ottidmes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] configure the evaluation of modules in a modular way
Date: Wed, 12 Dec 2018 01:41:49 +0000
Message-ID: <51894.rc240856765@nixpkgs.nixlore.dev>
In-Reply-To: <51894.patch.699df31575e0@nixpkgs.nixlore.dev>
References: <51894@nixpkgs.nixlore.dev> <51894.patch.699df31575e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51894#discussion_r240856765
X-GitHub-Login: ottidmes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -10,26 +10,20 @@ with lib.types;
> [...]
>  
> -  /* Evaluate a set of modules.  The result is a set of two
> +  evalModules = import ./eval-modules.nix;
> +
> +  /* Evaluate a set of modules. The result is a set of two
>       attributes: ‘options’: the nested set of all option declarations,
> -     and ‘config’: the nested set of all option values.
> -     !!! Please think twice before adding to this argument list! The more

This comment should probably be retained and put above the new `evalModules` and maybe indicate that they are there only for backwards compatibility, and as such should be considered deprecated.
