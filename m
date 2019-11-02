From: "deadloko" <deadloko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtcreator 4.9.1 -> 4.10.0
Date: Sat, 02 Nov 2019 05:29:12 +0000
Message-ID: <70573.rc341799833@nixpkgs.nixlore.dev>
In-Reply-To: <70573.rc339527380@nixpkgs.nixlore.dev>
References: <70573@nixpkgs.nixlore.dev> <70573.rc339527380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70573#discussion_r341799833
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

Ok, i've splitted up the patch into two different patches and added comment.

>> Looking at the code [1], it appears that "removeClangSystemHeaderPaths" removes the system clang include directories. It's not clear at all why we should disable this. Perhaps it is supposed to be able to find includes from clang_qt_vendor instead?

As i previously mentioned qtcreator in classic linux packaging comes with clang, clazy and it's includes in one single package. Path for it is something like `/usr/share/qtcreator/include ...`
In our case we reuse system clang recipe to build different sources for clang, so it's pathes still found by system paths.

>> Also is this an issue that is seen in 4.10.0 only or 4.9.1 as well?

They changed behavior, previously system paths was removed only if there is "darwin" in system triple, as i don't have mac to test it i leave'd it untouched. So 4.9.1 worked as intended.
