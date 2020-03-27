From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos gerrit module
Date: Fri, 27 Mar 2020 05:44:04 +0000
Message-ID: <82929.rc399046696@nixpkgs.nixlore.dev>
In-Reply-To: <82929.rc399046304@nixpkgs.nixlore.dev>
References: <82929@nixpkgs.nixlore.dev> <82929.rc399046304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82929#discussion_r399046696
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/gerrit.nix b/nixos/modules/services/web-apps/gerrit.nix
> @@ -0,0 +1,218 @@
> [...]
> +  # NixOS option type for git-like configs
> +  gitIniType = with types;
> +    let
> +      primitiveType = either str (either bool int);
> +      multipleType = either primitiveType (listOf primitiveType);
> +      sectionType = lazyAttrsOf multipleType;
> +      supersectionType = lazyAttrsOf (either multipleType sectionType);
> +    in lazyAttrsOf supersectionType;

Or alternatively just using `attrsOf` instead (which then doesn't support values to depend on other values, which is probably fine here)
