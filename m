From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] arrow-cpp: add pkgsStatic support
Date: Fri, 03 Jan 2020 00:41:03 +0000
Message-ID: <75798.rc362679750@nixpkgs.nixlore.dev>
In-Reply-To: <75798.patch.0aeacdeaae6f@nixpkgs.nixlore.dev>
References: <75798@nixpkgs.nixlore.dev> <75798.patch.0aeacdeaae6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75798#discussion_r362679750
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/woff2/brotli-static.patch b/pkgs/development/web/woff2/brotli-static.patch
> @@ -0,0 +1,36 @@
> [...]
> +-find_library(BROTLIDEC_LIBRARIES
> +-    NAMES brotlidec
> +-    HINTS ${PC_BROTLIDEC_LIBDIR}
> +-)
> ++if(NOT BUILD_SHARED_LIBS)
> ++  set(_S "STATIC_")
> ++endif()
> ++set(BROTLIDEC_LIBRARIES ${PC_BROTLIDEC_${_S}LIBRARIES})

It seems like the only reason why we need this is because we are applying google/brotli#655 which is not upstream yet. The problem is that other than fixing BUILD_SHARED_LIBS it also sneakily does this:
```
-target_link_libraries(brotlidec-static brotlicommon-static)
-target_link_libraries(brotlienc-static brotlicommon-static)
-
```

I think the 7ebd5999bd11 needs to be reworked to not use unsupported patch. Instead, we could remove the shared libraries and symlink the static ones in their place (also suggested in https://github.com/google/brotli/pull/655#issuecomment-376515181).
cc @matthewbauer @domenkozar
