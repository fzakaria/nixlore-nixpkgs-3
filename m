From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] arrow-cpp: add pkgsStatic support
Date: Sun, 29 Dec 2019 21:11:58 +0000
Message-ID: <75798.rc361872563@nixpkgs.nixlore.dev>
In-Reply-To: <75798.rc361862237@nixpkgs.nixlore.dev>
References: <75798@nixpkgs.nixlore.dev> <75798.rc361862237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75798#discussion_r361872563
X-GitHub-Login: tobim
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

I opened https://gitlab.kitware.com/cmake/cmake/issues/20136 instead, with that, a cleaner solution is possible. I'm just wary that google open source projects often don't reply to PRs. See
https://github.com/google/woff2/pull/112 for example, I hoped that this patch would fix our problem, but that did not work for me.
