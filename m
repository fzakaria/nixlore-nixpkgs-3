From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envoy: 1.3.0 -> 1.11.1
Date: Mon, 23 Sep 2019 13:45:12 +0000
Message-ID: <69279.rc327122287@nixpkgs.nixlore.dev>
In-Reply-To: <69279.rc327110625@nixpkgs.nixlore.dev>
References: <69279@nixpkgs.nixlore.dev> <69279.rc327110625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69279#discussion_r327122287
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

Ah yes I see. I would have expected `--output_user_root` to not add the hash. I guess because we control which directory that is we can then drop just the symlinks that point to that directory. Maybe we can rename it while we're at it, `tmp` didn't make it obvious that it was the output user root.
