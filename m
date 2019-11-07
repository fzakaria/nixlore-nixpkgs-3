From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Prevent `mkIf`'s from being `//`'d, and co.
Date: Thu, 07 Nov 2019 17:55:06 +0000
Message-ID: <72949.rc343790331@nixpkgs.nixlore.dev>
In-Reply-To: <72949.patch.7a71057cd6d1@nixpkgs.nixlore.dev>
References: <72949@nixpkgs.nixlore.dev> <72949.patch.7a71057cd6d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72949#discussion_r343790331
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -497,7 +508,48 @@ rec {
> [...]
> +    error: value is a function while a set was expected
> +
> +    > opaqueUnwrap (opaqueWrap { x = true; })
> +    { x = true; }
> +
> +  */
> +  opaqueWrap = value: { _opaqueWrapper }: value;
> +  isOpaqueWrapper = x: builtins.isFunction x && builtins.functionArgs x == { _opaqueWrapper = false; };

nit: To avoid comparing attribute sets use `builtins.functionArgs x ? _opaqueWrapper`
