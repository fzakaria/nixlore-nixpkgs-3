From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Sat, 14 Jan 2017 02:44:39 +0000
Message-ID: <21268.rc96106837@nixpkgs.nixlore.dev>
In-Reply-To: <21268.rc96100861@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev> <21268.rc96100861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#discussion_r96106837
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
> @@ -0,0 +1,76 @@
> +# The `splicedPackages' package set, and its use by `callPackage`
> +#
> +# The `buildPackages` pkg set is a new concept, and the vast majority package
> +# expression (the other *.nix files) are not designed with it in mind. This
> +# presents us with a problem with how to get the right version (build-time vs
> +# run-time) of a package to a consumer that isn't used to thinking so cleverly.

True, but by that token would could just have every package just take `{pkgs, buildPackages}: ..`. I...don't actually see a problem with that, but would go against the `callPackage` style.

Separately, since most of the time the package has a build- or run- intention, people have talked about making a "curated" splicing with sane defaults.
