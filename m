From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replacing modules
Date: Wed, 15 Feb 2017 23:40:31 +0000
Message-ID: <22764.rc101412404@nixpkgs.nixlore.dev>
In-Reply-To: <22764.patch.8f503ce015a1@nixpkgs.nixlore.dev>
References: <22764@nixpkgs.nixlore.dev> <22764.patch.8f503ce015a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22764#discussion_r101412404
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -87,6 +84,16 @@ rec {
> [...]
>  
> +
> + /* Filter disabled modules. Modules can be disabled allowing
> +    their implementation to be replaced. */
> + filterModules = modules:
> +   let
> +     moduleKey = m: if isString m then toString ../nixos/modules + "/" + m else toString m;
> +     disabledKeys = map moduleKey (concatMap (m: m.disabledModules) modules);

Design question, before accepting this change.  Do we want to exclude a single module, or do we want to exclude a single module and all the modules that are inherited by it?
