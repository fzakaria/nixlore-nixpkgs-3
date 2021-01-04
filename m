From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] resholve: init at 0.4.0
Date: Mon, 04 Jan 2021 01:16:45 +0000
Message-ID: <85827.rc551081182@nixpkgs.nixlore.dev>
In-Reply-To: <85827.patch.30b58c9cdf7e@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev> <85827.patch.30b58c9cdf7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827#discussion_r551081182
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/resholve-package.nix b/pkgs/development/misc/resholve/resholve-package.nix
> @@ -0,0 +1,128 @@
> [...]
> +
> +  /* Special-case directive value representations by type */
> +  makeDirective = solution: env: name: val:
> +    if builtins.isInt val then builtins.toString val
> +    else if builtins.isString val then name
> +    else if true == val then name
> +    else if false == val then "" # omit!
> +    else if null == val then "" # omit!

```suggestion
    else if false == val or null == val then "" # omit!
```

Not sure if this works in nix right now.
