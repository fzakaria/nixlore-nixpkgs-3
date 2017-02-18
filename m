From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replacing modules
Date: Sat, 18 Feb 2017 17:20:50 +0000
Message-ID: <22764.rc101897553@nixpkgs.nixlore.dev>
In-Reply-To: <22764.rc101411325@nixpkgs.nixlore.dev>
References: <22764@nixpkgs.nixlore.dev> <22764.rc101411325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22764#discussion_r101897553
X-GitHub-Login: LnL7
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

I just found [`specialArgs.modulesPath`](https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/eval-config.nix#L52). If we used that, other module sets would get the same behaviour if they define define it there.
