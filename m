From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgs.overrideWithScope
Date: Wed, 01 Aug 2018 00:19:14 +0000
Message-ID: <44196.rc206722673@nixpkgs.nixlore.dev>
In-Reply-To: <44196.patch.dd2962357e9b@nixpkgs.nixlore.dev>
References: <44196@nixpkgs.nixlore.dev> <44196.patch.dd2962357e9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44196#discussion_r206722673
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -64,20 +65,25 @@ rec {
> [...]
> -  makeOverridable = f: origArgs:
> +  makeOverridable = f: origArgs: makeOverridableWithArgs f (lib.functionArgs f) origArgs;
> +  makeOverridableWithArgs = f: fnArgs: origArgs:
>      let
>        ff = f origArgs;
>        overrideWith = newArgs: origArgs // (if lib.isFunction newArgs then newArgs origArgs else newArgs);
> +      intersectArgs = if fnArgs != {} then builtins.intersectAttrs fnArgs else (a: a);
> +      overrideWithScope = newScope: overrideWith (intersectArgs newScope);

Very cool, now I can finally get rid of a bit of churn in some of my Nix expressions, thanks :-)

One minor nitpick however:

If my assumption is correct that `newScope` should always be an attribute set (`intersectAttrs` would bail out if not), there is no need to go through `isFunction` in `overrideWith` above again, so removing `intersectArgs` and changing `overrideWithScope` to the following would avoid that:

```nix
newScope: origArgs // (if fnArgs != {} then builtins.intersectAttrs fnArgs newScope else newScope)
```
