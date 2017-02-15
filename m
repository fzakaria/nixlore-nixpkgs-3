From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replacing modules
Date: Wed, 15 Feb 2017 23:58:44 +0000
Message-ID: <22764.rc101415171@nixpkgs.nixlore.dev>
In-Reply-To: <22764.rc101411325@nixpkgs.nixlore.dev>
References: <22764@nixpkgs.nixlore.dev> <22764.rc101411325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22764#discussion_r101415171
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

If you can find a way such that one can move this default path as an argument of the module system instead of as a static string in it, this might be preferable.

An example, even without leaving NixOS, is for sub-modules which are defined in different paths, should we name the complete NixOS module path within NixOS, or just name it as a relative file, as this trick is doing for NixOS modules.
