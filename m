From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Minor module improvements
Date: Mon, 16 Mar 2020 23:11:16 +0000
Message-ID: <82751.rc393361515@nixpkgs.nixlore.dev>
In-Reply-To: <82751.patch.e931de58a2f7@nixpkgs.nixlore.dev>
References: <82751@nixpkgs.nixlore.dev> <82751.patch.e931de58a2f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82751#discussion_r393361515
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -295,7 +298,9 @@ rec {
>              in
>                throw "The option `${showOption loc}' in `${firstOption._file}' is a prefix of options in `${firstNonOption._file}'."
>            else
> -            mergeModules' loc decls defns
> +            let invalidDefs = filter (def: ! isAttrs def.value) defns';
> +            in if invalidDefs == [] then mergeModules' loc decls defns
> +            else throw "The option path `${showOption loc}' is an attribute set of options, but it is defined to not be an attribute set in `${(head invalidDefs).file}'."

```suggestion
            else throw "The option path `${showOption loc}' is an attribute set of options, but it is defined to not be an attribute set in `${(head invalidDefs).file}'. Did you define its value at the correct and complete path?"
```
