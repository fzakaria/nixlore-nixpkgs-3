From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protobuf3: support cross compilation
Date: Mon, 15 Oct 2018 12:18:14 +0000
Message-ID: <48450.rc225142904@nixpkgs.nixlore.dev>
In-Reply-To: <48450.rc225108775@nixpkgs.nixlore.dev>
References: <48450@nixpkgs.nixlore.dev> <48450.rc225108775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48450#discussion_r225142904
X-GitHub-Login: lheckemann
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

Good call!
