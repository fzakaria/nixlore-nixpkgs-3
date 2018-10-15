From: "ryan4729" <ryan4729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protobuf3: support cross compilation
Date: Mon, 15 Oct 2018 10:26:21 +0000
Message-ID: <48450.rc225113194@nixpkgs.nixlore.dev>
In-Reply-To: <48450.rc225108775@nixpkgs.nixlore.dev>
References: <48450@nixpkgs.nixlore.dev> <48450.rc225108775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48450#discussion_r225113194
X-GitHub-Login: ryan4729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/protobuf/generic-v3.nix b/pkgs/development/libraries/protobuf/generic-v3.nix
> @@ -1,13 +1,12 @@
> [...]
> -, buildProtobuf ? null
>  , version, sha256
>  , ...
>  }:
>  
> -stdenv.mkDerivation rec {
> +let
> +mkProtobufDerivation = buildProtobuf: stdenv: stdenv.mkDerivation rec {

I can't do this because the host and build protobuf versions must match. `buildPackages.protobuf` is defined in `all-packages.nix` as ` protobuf = protobuf3_6;`. So using `buildPackages.protobuf`, when I try to cross-compile e.g. `protobuf3_1` I see that it wants to build `protobuf3_6` for the build version:

```
these derivations will be built:
  /nix/store/cszcilxncv2hhxb5n5j41y1bxbxbwcb6-protobuf-3.6.1.drv
  /nix/store/lp6xfnwlli29r24vb9pmrgmnd84zbd7m-protobuf-3.1.0-aarch64-unknown-linux-gnu.drv
```

The protobuf docs say they want the versions to match in the cross compile: https://github.com/protocolbuffers/protobuf/blob/master/src/README.md:
> Either way, you must make sure that the protoc executable you use has the same version as the protobuf source code you are trying to use it with.
