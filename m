From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] protobuf: build with cmake instead of autoconf
Date: Wed, 15 Apr 2020 18:29:07 +0000
Message-ID: <84824.rc409047772@nixpkgs.nixlore.dev>
In-Reply-To: <84824.rc409034737@nixpkgs.nixlore.dev>
References: <84824@nixpkgs.nixlore.dev> <84824.rc409034737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84824#discussion_r409047772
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

The good thing about "-DCMAKE_INSTALL_LIBDIR=lib" is that we can search for it through nixpkgs and see packages affected.

Also, I am still not sure how your patch works.
