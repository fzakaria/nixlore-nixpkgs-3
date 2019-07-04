From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yder: init at 1.4.5
Date: Thu, 04 Jul 2019 19:24:22 +0000
Message-ID: <64156.rc300487044@nixpkgs.nixlore.dev>
In-Reply-To: <64156.rc300484013@nixpkgs.nixlore.dev>
References: <64156@nixpkgs.nixlore.dev> <64156.rc300484013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64156#discussion_r300487044
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/yder/fix-darwin.patch b/pkgs/development/libraries/yder/fix-darwin.patch
> @@ -0,0 +1,420 @@
> [...]
> ++            OUTPUT_NAME yder)
> ++endif ()
> ++
> + # build yder-cfg.h file
> + configure_file(${INC_DIR}/yder-cfg.h.in ${PROJECT_BINARY_DIR}/yder-cfg.h)
> + set (CMAKE_EXTRA_INCLUDE_FILES ${PROJECT_BINARY_DIR})
> +diff --git i/Makefile w/Makefile
> +deleted file mode 100644

Oh, those deletions weren't supposed to be included - that was from some experimentation that I did. The main change is of that in `CMakeLists.txt`.
