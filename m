From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP grpc: fix static musl build
Date: Sat, 18 Jan 2020 21:20:55 +0000
Message-ID: <76877.rc368249189@nixpkgs.nixlore.dev>
In-Reply-To: <76877.patch.273c56bbc310@nixpkgs.nixlore.dev>
References: <76877@nixpkgs.nixlore.dev> <76877.patch.273c56bbc310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76877#discussion_r368249189
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/grpc/default.nix b/pkgs/development/libraries/grpc/default.nix
> @@ -27,8 +29,9 @@ stdenv.mkDerivation rec {
>        "-DgRPC_SSL_PROVIDER=package"
>        "-DgRPC_PROTOBUF_PROVIDER=package"
>        "-DgRPC_GFLAGS_PROVIDER=package"
> -      "-DBUILD_SHARED_LIBS=ON"
> +      "-DBUILD_SHARED_LIBS=${if enableShared then "ON" else "OFF"}"

This should not be necessary since the `makeStaticLibraries` adapter appends `-DBUILD_SHARED_LIBS=OFF` already.
