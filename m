From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grpc: 1.10.1 -> 1.15.0
Date: Tue, 25 Sep 2018 16:40:09 +0000
Message-ID: <47348.rc220268056@nixpkgs.nixlore.dev>
In-Reply-To: <47348.patch.f34649e7f53e@nixpkgs.nixlore.dev>
References: <47348@nixpkgs.nixlore.dev> <47348.patch.f34649e7f53e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47348#discussion_r220268056
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/grpc/default.nix b/pkgs/development/libraries/grpc/default.nix
> @@ -1,14 +1,14 @@
> -{ stdenv, fetchurl, cmake, zlib, c-ares, pkgconfig, openssl, protobuf, gflags }:
> +{ stdenv, fetchurl, cmake, zlib, c-ares, pkgconfig, openssl, protobuf3_6, gflags }:

Please keep `protobuf` here; override it with
```
grpc = callPackage … {
  protobuf = protobuf3_6;
}
```
in `all-packages.nix`.
