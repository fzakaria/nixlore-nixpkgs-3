From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] nixpkgs: Begin moving to buildSystem parameter, away from crossSystem
Date: Thu, 22 Nov 2018 13:49:42 +0000
Message-ID: <50875.c441036406@nixpkgs.nixlore.dev>
In-Reply-To: <50875@nixpkgs.nixlore.dev>
References: <50875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50875#issuecomment-441036406
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry about that!

No problem!

>     * buildSystem should be the same thing as localSystem. Renames are fine but this pr seems to treat them differently.

The `build` and `local` serve the same purpose, but `build` doesn't have to be specified by the user if it is the same as `hostSystem`.

>     * hostSystem is such a loaded term that I want to avoid using. “Host” in some contexts is what in Nixpkgs we thing of as “build”. It’s the legacy of autoconf naming.

Ok, let's call it `runSystem`. I'd argue that this one is simple "the" `system`, but that name seems to be taken.

>     * defaulting to null produces too many conditionals IMO.

An implementation concern. I'll see if I can rewrite it such that it has fewer conditionals. I do think that the user interface here is more important than the number of conditionals.

> The defaults that i would like would be:
>       
>       * localSystem is the system nix autodetects
>       * crossSystem == localSystem in native builds

 - nothing specified -> build = current, run = current (native build, same behavior)
 - run specified -> build = current, run = args.run (similar to specifying crossSystem)
 - build specified -> build = args.build, run = current (new behavior, useful for doing remote cross builds while using the 'run' device)
 - both specified -> obvious (fully specified, same behavior)

This seems like a very simple "intuitive" defaults scheme to me.

The only issue is that you now have to give two arguments for a remote non-cross build of a foreign architecture; for example a darwin user deploying to linux using a linux build farm.
Some choices:
 * Accept this; require two arguments for a remote build
 * Keep `localSystem` around for the purpose of a remote building shorthand - mutually exclusive with the other flags after deprecation period
 * Introduce a `remoteSystem` parameter to serve as a shorthand - mutually exclusive with the other flags. `localSystem` can be removed after deprecation period
 * Change the `runSystem`-only invocation to set `buildSystem` too - require both for cross compilation
 * Change the `buildSystem`-only invocation to set `runSystem` too - similar to setting `localSystem` currently. This complicates the defaults, requiring more documentation etc.
 * Instead of defaulting to `currentSystem`, we could default to `system` which then defaults to `currentSystem`. This means reintroducing a `system` parameter that may or may not be compatible with a currently obsolete `system` parameter.

I quite like the latter option, but I don't know enough about the history of cross compilation yet to judge it. It seems quite elegant:
`system` overrides the default, `currentSystem`
`buildSystem` overrides `system` but only for build
`runSystem` overrides `system` but only for run
