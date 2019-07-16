From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Build Tensorflow and libtensorflow from source
Date: Tue, 16 Jul 2019 12:53:50 +0000
Message-ID: <64716.rc303890629@nixpkgs.nixlore.dev>
In-Reply-To: <64716.patch.e458a3401288@nixpkgs.nixlore.dev>
References: <64716@nixpkgs.nixlore.dev> <64716.patch.e458a3401288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64716#discussion_r303890629
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-bazel-package/default.nix b/pkgs/build-support/build-bazel-package/default.nix
> @@ -99,40 +109,13 @@ in stdenv.mkDerivation (fBuildAttrs // {
> [...]
>        --output_base="$bazelOut" \
>        --output_user_root="$bazelUserRoot" \
>        build \
>        -j $NIX_BUILD_CORES \
> -      "''${copts[@]}" \
> -      "''${host_copts[@]}" \
> -      "''${linkopts[@]}" \
> -      "''${host_linkopts[@]}" \

Agreed with removing all these as commented in https://github.com/NixOS/nixpkgs/pull/56033#issuecomment-511799691.
