From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Minor module improvements
Date: Wed, 18 Mar 2020 03:46:29 +0000
Message-ID: <82751.rc394091788@nixpkgs.nixlore.dev>
In-Reply-To: <82751.patch.e931de58a2f7@nixpkgs.nixlore.dev>
References: <82751@nixpkgs.nixlore.dev> <82751.patch.e931de58a2f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82751#discussion_r394091788
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -295,7 +299,9 @@ rec {
>              in
>                throw "The option `${showOption loc}' in `${firstOption._file}' is a prefix of options in `${firstNonOption._file}'."
>            else
> -            mergeModules' loc decls defns
> +            if all (def: isAttrs def.value) defns' then mergeModules' loc decls defns
> +            else let firstInvalid = findFirst (def: ! isAttrs def.value) null defns';
> +            in throw "The option path `${showOption loc}' is an attribute set of options, but it is defined to not be an attribute set in `${firstInvalid.file}'. Did you define its value at the correct and complete path?"

Only in the case of a failure does this code actually try to figure out which element is problematic. For the successful case only the `all` builtin is used.
