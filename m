From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib{std,}c++: Fix setup hooks for cross
Date: Thu, 03 May 2018 22:43:28 +0000
Message-ID: <39947.rc185955997@nixpkgs.nixlore.dev>
In-Reply-To: <39947.rc185951999@nixpkgs.nixlore.dev>
References: <39947@nixpkgs.nixlore.dev> <39947.rc185951999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39947#discussion_r185955997
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/libstdc++-hook.sh b/pkgs/development/compilers/gcc/libstdc++-hook.sh
> @@ -1,2 +1,13 @@
> -export NIX_CXXSTDLIB_COMPILE+=" -isystem $(echo -n @gcc@/include/c++/*) -isystem $(echo -n @gcc@/include/c++/*)/$(@gcc@/bin/gcc -dumpmachine)"
> -export NIX_CXXSTDLIB_LINK=" -stdlib=libstdc++"
> +# The `hostOffset` describes how the host platform of the dependencies are slid
> +# relative to the depending package. It is brought into scope of the setup hook
> +# defined as the role of the dependency whose hooks is being run.
> +case $hostOffset in
> +    -1) local role='BUILD_' ;;

They actually are, but also I should manually unset. I really wished `local` in a source file did the obvious thing (`$1` does!), but that is not the case.
