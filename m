From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Wed, 04 Jan 2017 17:36:02 +0000
Message-ID: <21268.rc94627605@nixpkgs.nixlore.dev>
In-Reply-To: <21268.patch.e68f1802e415@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev> <21268.patch.e68f1802e415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#discussion_r94627605
X-GitHub-Login: nbp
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

`overridePackages` should not be used within Nixpkgs.

Note that attribute sets and update operators are not lazy, so just naming the attribute implies evaluating the list of extend function, even though the latest right-hand-side of the update operator is the last set to add the attribute in the attribute set.

Thus, overridePackages is actually costly as it does request to evaluate all the top-level of all the layers, only to collect the attribute names which compose the set from which you only take the `overridePackages` attribute.
