From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] arrow-cpp: add pkgsStatic support
Date: Sun, 29 Dec 2019 17:09:32 +0000
Message-ID: <75798.rc361862125@nixpkgs.nixlore.dev>
In-Reply-To: <75798.r336967287@nixpkgs.nixlore.dev>
References: <75798@nixpkgs.nixlore.dev> <75798.r336967287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75798#discussion_r361862125
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/woff2/brotli-dependencies.patch b/pkgs/development/web/woff2/brotli-dependencies.patch
> @@ -0,0 +1,59 @@
> [...]
> +-# See https://cmake.org/Wiki/CMake_RPATH_handling#Always_full_RPATH
> +-set(CMAKE_SKIP_BUILD_RPATH FALSE)
> +-set(CMAKE_BUILD_WITH_INSTALL_RPATH FALSE)
> +-set(CMAKE_INSTALL_RPATH_USE_LINK_PATH TRUE)
> +-list(FIND CMAKE_PLATFORM_IMPLICIT_LINK_DIRECTORIES "${CMAKE_INSTALL_LIBDIR}" isSystemDir)
> +-if ("${isSystemDir}" STREQUAL "-1")
> +-  set(CMAKE_INSTALL_RPATH "${CMAKE_INSTALL_LIBDIR}")
> +-endif()

Can we do without this part? Maybe, `cmakeFlags = "-DCMAKE_SKIP_BUILD_RPATH:BOOL=TRUE"`?
