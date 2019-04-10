From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grpc: update version and build shared libs
Date: Wed, 10 Apr 2019 06:16:56 +0000
Message-ID: <59232.rc273803048@nixpkgs.nixlore.dev>
In-Reply-To: <59232.patch.93d61e5c23de@nixpkgs.nixlore.dev>
References: <59232@nixpkgs.nixlore.dev> <59232.patch.93d61e5c23de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59232#discussion_r273803048
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/grpc/default.nix b/pkgs/development/libraries/grpc/default.nix
> @@ -18,6 +18,7 @@ stdenv.mkDerivation rec {
>        "-DgRPC_SSL_PROVIDER=package"
>        "-DgRPC_PROTOBUF_PROVIDER=package"
>        "-DgRPC_GFLAGS_PROVIDER=package"
> +      "-DBUILD_SHARED_LIBS=ONE"

You probably want `=ON` instead of `=ONE`?
