From: "eamsden" <eamsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] protobuf: build with cmake instead of autoconf
Date: Wed, 15 Apr 2020 18:17:59 +0000
Message-ID: <84824.rc409041355@nixpkgs.nixlore.dev>
In-Reply-To: <84824.rc409038296@nixpkgs.nixlore.dev>
References: <84824@nixpkgs.nixlore.dev> <84824.rc409038296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84824#discussion_r409041355
X-GitHub-Login: eamsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/protobuf/generic-v3.nix b/pkgs/development/libraries/protobuf/generic-v3.nix
> @@ -1,60 +1,68 @@
> [...]
> -  '';
> +  patches =
> +    [ ./protobuf-cmake.patch ]
> +    # In version 3.6.X,
> +    # CMake doesn't generate the version.rc file from version.rc.in.
> +    ++ lib.optional
> +       (lib.versionAtLeast version "3.6" && lib.versionOlder version "3.7")
> +       ./protobuf-3.6-cmake-versionrc.patch;

It causes the build to fail, but just for version 3.6, if we don't generate it, thus the version bounding check.
