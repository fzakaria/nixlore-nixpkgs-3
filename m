From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Sat, 14 Jan 2017 01:14:20 +0000
Message-ID: <21268.rc96102963@nixpkgs.nixlore.dev>
In-Reply-To: <21268.rc96102354@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev> <21268.rc96102354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#discussion_r96102963
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/booter.nix b/pkgs/stdenv/booter.nix
> @@ -55,7 +55,18 @@ stageFuns: let
> [...]
> +    # Build wrappers are always added to the previous stage, and always
> +    # always added to build packages. That means we need to also extend the
> +    # current stage if it is used as its own build packages. Note that the
> +    # *returned* current stage is never so extended, regardless of what
> +    # build packages are used.
> +    buildWrappers = import ../top-level/build-wrappers.nix self;
> +    finalSoFar =
> +      if finalSoFar_ ? overridePackages

When it is a `__raw` one---early, early stage in practice.
