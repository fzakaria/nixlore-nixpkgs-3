From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] protobuf: build with cmake instead of autoconf
Date: Fri, 08 May 2020 05:37:33 +0000
Message-ID: <84824.rc421948624@nixpkgs.nixlore.dev>
In-Reply-To: <84824.patch.0351abd8cb0f@nixpkgs.nixlore.dev>
References: <84824@nixpkgs.nixlore.dev> <84824.patch.0351abd8cb0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84824#discussion_r421948624
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/protobuf/generic-v3.nix b/pkgs/development/libraries/protobuf/generic-v3.nix
> @@ -1,60 +1,68 @@
> [...]
>  , version, sha256
>  , ...
>  }:
> -
> -let
> -mkProtobufDerivation = buildProtobuf: stdenv: stdenv.mkDerivation {
> +stdenv.mkDerivation rec {
> +  # make sure you test also -A pythonPackages.protobuf

Maybe add

```nix
passthru = {
  tests = {
    python = python3.pkgs.protobuf;
  };
};
```

Ofborg will then check the python module automatically.
