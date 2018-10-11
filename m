From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retdec: 3.0 -> 3.2
Date: Thu, 11 Oct 2018 19:36:28 +0000
Message-ID: <48180.rc224578210@nixpkgs.nixlore.dev>
In-Reply-To: <48180.rc224437652@nixpkgs.nixlore.dev>
References: <48180@nixpkgs.nixlore.dev> <48180.rc224437652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48180#discussion_r224578210
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/retdec/default.nix b/pkgs/development/tools/analysis/retdec/default.nix
> @@ -1,121 +1,220 @@
> [...]
> -      xargs -0 sed -i -e 's|GIT_REPOSITORY.*|URL ${jsoncpp}|'
> -    find . -wholename "*/deps/googletest/CMakeLists.txt" -print0 | \
> -      xargs -0 sed -i -e 's|GIT_REPOSITORY.*|URL ${googletest}|'
> -    find . -wholename "*/deps/tinyxml2/CMakeLists.txt" -print0 | \
> -      xargs -0 sed -i -e 's|GIT_REPOSITORY.*|URL ${tinyxml2}|'
> +  cmakeFlags = [
> +    "-DRETDEC_TESTS=ON" # build tests
> +  ];

Yes at least some tests :). They failed to catch that the upx dependency couldn't be found though, so maybe not perfectly reliable.
