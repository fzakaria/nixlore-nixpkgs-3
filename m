From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Deprecate string configureFlags
Date: Sat, 01 Sep 2018 14:52:48 +0000
Message-ID: <45886.rc214515688@nixpkgs.nixlore.dev>
In-Reply-To: <45886.rc214512619@nixpkgs.nixlore.dev>
References: <45886@nixpkgs.nixlore.dev> <45886.rc214512619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45886#discussion_r214515688
X-GitHub-Login: Ericson2314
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

@edolstra Currently because of the way configurePlatforms is handled, it's already a list anyways, so there is no risk of mass rebuilds.

In general, I rather default everything to `[]`, `false`, etc (or conversely filter out everything that isn't needed) so that the no-rebuild trick happens automatically without needing to write awkward things at the package level.
