From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Sat, 14 Jan 2017 00:42:38 +0000
Message-ID: <21268.rc96100861@nixpkgs.nixlore.dev>
In-Reply-To: <21268.patch.33a00cfa6806@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev> <21268.patch.33a00cfa6806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#discussion_r96100861
X-GitHub-Login: shlevy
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

Do we eventually want to deprecate these and force usage of `buildPackages` directly, or are we keeping the native/non-native distinction long term?
