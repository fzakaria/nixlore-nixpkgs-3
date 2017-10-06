From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tqsl: init at 2.3.1
Date: Fri, 06 Oct 2017 10:11:17 +0000
Message-ID: <30146.rc143155134@nixpkgs.nixlore.dev>
In-Reply-To: <30146.rc143133214@nixpkgs.nixlore.dev>
References: <30146@nixpkgs.nixlore.dev> <30146.rc143133214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30146#discussion_r143155134
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tqsl/cmake_lib_path.patch b/pkgs/applications/misc/tqsl/cmake_lib_path.patch
> @@ -0,0 +1,12 @@
> [...]
> +--- tqsl-2.3.1/src/CMakeLists.txt	2017-04-17 20:53:22.000000000 -0400
> ++++ tqsl-2.3.1b/src/CMakeLists.txt	2017-10-05 21:14:39.048329343 -0400
> +@@ -54,7 +54,7 @@
> + if(NOT APPLE AND NOT WIN32)
> + set_source_files_properties(location.cpp PROPERTIES COMPILE_DEFINITIONS CONFDIR="${CMAKE_INSTALL_PREFIX}/share/TrustedQSL/")
> + set(HEADERS_TO_INSTALL tqsllib.h tqslerrno.h cabrillo.h adif.h tqslconvert.h)
> +-install(TARGETS tqsllib DESTINATION lib$(LIB_SUFFIX))
> ++install(TARGETS tqsllib DESTINATION lib${LIB_SUFFIX})

Just dug this up: https://sourceforge.net/p/trustedqsl/mailman/message/35820793/

They've already fixed it. Just haven't released the changes yet.
