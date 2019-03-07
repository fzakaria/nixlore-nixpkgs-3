From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Thu, 07 Mar 2019 00:50:55 +0000
Message-ID: <56227.rc263199292@nixpkgs.nixlore.dev>
In-Reply-To: <56227.patch.5a455a58aae1@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev> <56227.patch.5a455a58aae1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#discussion_r263199292
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
> @@ -50,22 +50,38 @@ in let
> [...]
>  
> +  configEval = lib.evalModules {
> +    modules = [
> +      ./config.nix
> +      ({ options, ... }: {
> +        _file = "nixpkgs.config";
> +        # filter-out known options, FIXME: remove this eventually
> +        config = lib.filterAttrs (n: v: options ? ${n}) config1;

```suggestion
        config = builtins.intersectAttrs options config1;
```
