From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] resholve: init at 0.4.0
Date: Mon, 04 Jan 2021 01:28:59 +0000
Message-ID: <85827.rc551082813@nixpkgs.nixlore.dev>
In-Reply-To: <85827.rc551081182@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev> <85827.rc551081182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827#discussion_r551082813
X-GitHub-Login: abathur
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

It does. Ex: https://github.com/NixOS/nixpkgs/blob/487141bc9328a24d96e916a6ca71dffdf4a4c743/lib/systems/default.nix#L33-L45
