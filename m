From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] protobuf: build with cmake instead of autoconf
Date: Wed, 15 Apr 2020 18:12:34 +0000
Message-ID: <84824.rc409038296@nixpkgs.nixlore.dev>
In-Reply-To: <84824.patch.0351abd8cb0f@nixpkgs.nixlore.dev>
References: <84824@nixpkgs.nixlore.dev> <84824.patch.0351abd8cb0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84824#discussion_r409038296
X-GitHub-Login: veprbl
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

Upstream only generates that one for windows:
https://github.com/protocolbuffers/protobuf/blob/7b8a241b575b756c4dd7a5aec7f7a60854d5f711/cmake/CMakeLists.txt#L219-L220
Why do we need it? If we need it, we should let upstream know by submitting the patch or filing an issue.
