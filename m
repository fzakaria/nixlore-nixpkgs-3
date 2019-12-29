From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] arrow-cpp: add pkgsStatic support
Date: Sun, 29 Dec 2019 22:15:17 +0000
Message-ID: <75798.rc361875316@nixpkgs.nixlore.dev>
In-Reply-To: <75798.rc361862237@nixpkgs.nixlore.dev>
References: <75798@nixpkgs.nixlore.dev> <75798.rc361862237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75798#discussion_r361875316
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/woff2/brotli-dependencies.patch b/pkgs/development/web/woff2/brotli-dependencies.patch
> @@ -0,0 +1,59 @@
> [...]
> +-find_library(BROTLIDEC_LIBRARIES
> +-    NAMES brotlidec
> +-    HINTS ${PC_BROTLIDEC_LIBDIR}
> +-)
> ++if(NOT BUILD_SHARED_LIBS)
> ++  set(_S "STATIC_")
> ++endif()
> ++set(BROTLIDEC_LIBRARIES ${PC_BROTLIDEC_${_S}LIBRARIES})

Great!
https://github.com/google/woff2/pull/112 is the ticket.
