From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replacing modules
Date: Wed, 15 Feb 2017 21:06:43 +0000
Message-ID: <22764.rc101382803@nixpkgs.nixlore.dev>
In-Reply-To: <22764.rc101213464@nixpkgs.nixlore.dev>
References: <22764@nixpkgs.nixlore.dev> <22764.rc101213464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22764#discussion_r101382803
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -87,6 +84,15 @@ rec {
> [...]
>      in result;
>  
> +
> + /* Remove modules if there is another module that 'disables' it it. */
> + filterModules = modules:
> +   let
> +     moduleKey = m: if isString m then toString ../nixos/modules + "/" + m else toString m;
> +     replacedKeys = map moduleKey (concatMap (m: m.disabledModules) modules);

yeah, that makes more sense.
