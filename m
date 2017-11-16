From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add isInStore and isPath, slighly change isStorePath
Date: Thu, 16 Nov 2017 10:35:49 +0000
Message-ID: <31715.rc151376250@nixpkgs.nixlore.dev>
In-Reply-To: <31715.rc151278230@nixpkgs.nixlore.dev>
References: <31715@nixpkgs.nixlore.dev> <31715.rc151278230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31715#discussion_r151376250
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -438,13 +438,53 @@ rec {
> [...]
> +       isInStore (toString ./types.nix)
> +       => false
> +       isInStore [] || isInStore 42 || isInStore {} || …
> +       => false
> +  */
> +  isInStore = s:
> +      (builtins.isString s || isPath s)
> +   && (builtins.substring 0 (builtins.stringLength builtins.storeDir) s) == builtins.storeDir;

Thanks
