From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openra with extra mods
Date: Wed, 09 Jan 2019 16:24:47 +0000
Message-ID: <53300.rc246448389@nixpkgs.nixlore.dev>
In-Reply-To: <53300.patch.1ae7384ddb34@nixpkgs.nixlore.dev>
References: <53300@nixpkgs.nixlore.dev> <53300.patch.1ae7384ddb34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53300#discussion_r246448389
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openra/packages.nix b/pkgs/games/openra/packages.nix
> @@ -0,0 +1,60 @@
> [...]
> +      so additional arguments can be passed as well.
> +
> +      The builders for engines and mods allow to delay specifying the name,
> +      by returning a function that expects a name, which we use, in this case,
> +      to base the name on the attribute name instead, preventing the need to specify the name twice
> +      if the attribute name and engine/mod name are equal.
> +  */
> +  buildOpenRASet = f: args: builtins.mapAttrs (name: value: if builtins.isFunction value then value name else value) (f ({

```suggestion
  buildOpenRASet = f: args: pkgs.stdenv.lib.mapAttrs (name: value: if builtins.isFunction value then value name else value) (f ({
```
