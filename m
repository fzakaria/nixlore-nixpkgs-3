From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] protobuf: build with cmake instead of autoconf
Date: Wed, 15 Apr 2020 18:06:27 +0000
Message-ID: <84824.rc409034737@nixpkgs.nixlore.dev>
In-Reply-To: <84824.patch.0351abd8cb0f@nixpkgs.nixlore.dev>
References: <84824@nixpkgs.nixlore.dev> <84824.patch.0351abd8cb0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84824#discussion_r409034737
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/protobuf/protobuf-cmake.patch b/pkgs/development/libraries/protobuf/protobuf-cmake.patch
> @@ -0,0 +1,13 @@
> [...]
> ++++ b/cmake/install.cmake
> +@@ -137,7 +137,7 @@ install(EXPORT protobuf-targets
> +   NAMESPACE protobuf::
> +   COMPONENT protobuf-export)
> + 
> +-install(DIRECTORY ${CMAKE_CURRENT_BINARY_DIR}/${CMAKE_INSTALL_CMAKEDIR}/
> ++install(DIRECTORY ${CMAKE_INSTALL_CMAKEDIR}/
> +   DESTINATION "${CMAKE_INSTALL_CMAKEDIR}"

I suspect you are trying to deal with an absolute path we set in our default setup-hook:
https://github.com/NixOS/nixpkgs/blob/2ef110ae64a96c0d16df86f8390cfe0af7ff45dc/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L81
But how can this work that you install from a directory in "$out" to itself.
I think, we typically workaround this by doing:
https://github.com/NixOS/nixpkgs/blob/2ef110ae64a96c0d16df86f8390cfe0af7ff45dc/pkgs/development/libraries/libfido2/default.nix#L45
