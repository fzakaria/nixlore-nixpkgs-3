From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replacing modules
Date: Wed, 15 Feb 2017 23:54:35 +0000
Message-ID: <22764.rc101414541@nixpkgs.nixlore.dev>
In-Reply-To: <22764.rc101411325@nixpkgs.nixlore.dev>
References: <22764@nixpkgs.nixlore.dev> <22764.rc101411325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22764#discussion_r101414541
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -87,6 +84,16 @@ rec {
> [...]
>      in result;
>  
> +
> + /* Filter disabled modules. Modules can be disabled allowing
> +    their implementation to be replaced. */
> + filterModules = modules:
> +   let
> +     moduleKey = m: if isString m then toString ../nixos/modules + "/" + m else toString m;

My point is that I do not understand why NixOS should be any different than any other consumers of the module system.
