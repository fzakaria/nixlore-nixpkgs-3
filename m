From: "deadloko" <deadloko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtcreator 4.9.1 -> 4.10.0
Date: Tue, 29 Oct 2019 01:49:09 +0000
Message-ID: <70573.rc339863629@nixpkgs.nixlore.dev>
In-Reply-To: <70573.rc339527380@nixpkgs.nixlore.dev>
References: <70573@nixpkgs.nixlore.dev> <70573.rc339527380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70573#discussion_r339863629
X-GitHub-Login: deadloko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/qtcreator/0001-Fix-clang-libcpp-regexp.patch b/pkgs/development/tools/qtcreator/0001-Fix-clang-libcpp-regexp.patch
> @@ -13,3 +13,12 @@ index b514c46..5f96358 100644
>       static const QRegularExpression includeRegExp("\\A(" + cppIncludes + ")\\z");
>   
>       // The same as includeRegExp but also matches /usr/local/include
> +@@ -134,8 +134,6 @@ void removeClangSystemHeaderPaths(HeaderPaths &headerPaths)
> + 
> + void HeaderPathFilter::tweakHeaderPaths()
> + {
> +-    removeClangSystemHeaderPaths(builtInHeaderPaths);

Cause it's solves the same problem, i may split it into two different patches or rename patch if needed.
