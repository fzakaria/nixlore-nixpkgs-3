From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envoy: 1.3.0 -> 1.11.1
Date: Mon, 23 Sep 2019 13:35:48 +0000
Message-ID: <69279.rc327117278@nixpkgs.nixlore.dev>
In-Reply-To: <69279.rc327110625@nixpkgs.nixlore.dev>
References: <69279@nixpkgs.nixlore.dev> <69279.rc327110625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69279#discussion_r327117278
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-bazel-package/default.nix b/pkgs/build-support/build-bazel-package/default.nix
> @@ -76,6 +76,11 @@ in stdenv.mkDerivation (fBuildAttrs // {
>        # For example, in Tensorflow-gpu build:
>        # platforms -> NIX_BUILD_TOP/tmp/install/35282f5123611afa742331368e9ae529/_embedded_binaries/platforms
>        find $bazelOut/external -maxdepth 1 -type l | while read symlink; do
> +        # There is a top level symlink that points to the source directory, we need to keep that
> +        target="$(readlink "$symlink")"
> +        if [[ "$target" == "$NIX_BUILD_TOP/source" ]]; then

I think it appears if they have external repositories that refer back to the root repository via `@//path:name` or `@envoy//path:name`.

Is the symlink removal here for symlinks to `NIX_BUILD_TOP/tmp` or to `/tmp`? Because if it's `/tmp` then we can delete all symlinks that point to outside of `NIX_BUILD_TOP`. But even if it points to `NIX_BUILD_TOP/tmp` why is that a problem? As long as it points inside `NIX_BUILD_TOP` rewriting the symlink the build part of the derivation should make it work?
