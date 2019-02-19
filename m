From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildBazelPackage: autodetect nix toolchain instead of Xcode one on macOS
Date: Tue, 19 Feb 2019 10:17:59 +0000
Message-ID: <56033.rc257973973@nixpkgs.nixlore.dev>
In-Reply-To: <56033.patch.c46e18626cf5@nixpkgs.nixlore.dev>
References: <56033@nixpkgs.nixlore.dev> <56033.patch.c46e18626cf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56033#discussion_r257973973
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-bazel-package/default.nix b/pkgs/build-support/build-bazel-package/default.nix
> @@ -90,7 +92,42 @@ in stdenv.mkDerivation (fBuildAttrs // {
> [...]
> +    linkopts=()
> +    host_linkopts=()
> +    for flag in $NIX_LD_FLAGS; do
> +      linkopts+=( "--linkopt=$flag" )
> +      host_linkopts+=( "--host_linkopt=$flag" )
> +    done
> +
> +    BAZEL_USE_CPP_ONLY_TOOLCHAIN=1 \

Does this work on Linux?
