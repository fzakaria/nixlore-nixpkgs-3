From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Wed, 04 Jan 2017 18:53:17 +0000
Message-ID: <21268.rc94641811@nixpkgs.nixlore.dev>
In-Reply-To: <21268.rc94627605@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev> <21268.rc94627605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#discussion_r94641811
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/booter.nix b/pkgs/stdenv/booter.nix
> @@ -0,0 +1,69 @@
> [...]
> +    folder = finalSoFar_: stageFun: let
> +        # Build wrappers are always added to the previous stage, and always
> +        # always added to build packages. That means we need to also extend the
> +        # current stage if it is used as its own build packages. Note that the
> +        # *returned* current stage is never so extended, regardless of what
> +        # build packages are used.
> +        buildWrappers = import ../top-level/build-wrappers.nix self;
> +        finalSoFar = finalSoFar_.overridePackages buildWrappers;

Ah you mean this unfortunate fact?
```
nix-repl> ((assert false; null) // { a = 1; }).a
error: assertion failed at (string):1:3
```
