From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildBazelPackage: autodetect nix toolchain instead of Xcode one on macOS
Date: Tue, 19 Feb 2019 04:52:27 +0000
Message-ID: <56033.rc257889911@nixpkgs.nixlore.dev>
In-Reply-To: <56033.patch.c46e18626cf5@nixpkgs.nixlore.dev>
References: <56033@nixpkgs.nixlore.dev> <56033.patch.c46e18626cf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56033#discussion_r257889911
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-bazel-package/default.nix b/pkgs/build-support/build-bazel-package/default.nix
> @@ -90,7 +90,36 @@ in stdenv.mkDerivation (fBuildAttrs // {
> [...]
> +      host_copts+=( "--host_copt=$flag" )
> +    done
> +    linkopts=()
> +    host_linkopts=()
> +    for flag in $NIX_LD_FLAGS; do
> +      linkopts+=( "--linkopt=$flag" )
> +      host_linkopts+=( "--host_linkopt=$flag" )
> +    done

@uri-canva why are all of these passed to bazel? Are they necessary? Can you perhaps add a comment (in the code) describing what are these doing and why are they necessary? Thanks!
