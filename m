From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Deprecate string configureFlags
Date: Sat, 01 Sep 2018 12:29:09 +0000
Message-ID: <45886.rc214512619@nixpkgs.nixlore.dev>
In-Reply-To: <45886.patch.7c82effc8c16@nixpkgs.nixlore.dev>
References: <45886@nixpkgs.nixlore.dev> <45886.patch.7c82effc8c16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45886#discussion_r214512619
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -209,8 +209,12 @@ rec {
> [...]
>            # This parameter is sometimes a string, sometimes null, and sometimes a list, yuck
>            configureFlags = let inherit (lib) optional elem; in
> -            (/**/ if lib.isString configureFlags then [configureFlags]
> -             else if configureFlags == null      then []
> +            (/**/ if lib.isString configureFlags then builtins.trace
> +               "String `configureFlags` is deprecated since 18.09. Please use a list of flags, each a string."
> +               [configureFlags]
> +             else if configureFlags == null then builtins.trace

I'm not sure `null` should be disallowed, since it has a special meaning because of the `__ignoreNulls` feature in Nix. For example, you can add an attribute like
```
configureFlags = if stdenv.isDarwin then ["blabla"] else null;
```
and this won't change the derivation on non-Darwin platforms (so doesn't cause a rebuild).
