From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: support for libcxx and specific clang version
Date: Tue, 25 Oct 2016 10:21:07 +0000
Message-ID: <19834.rc84872088@nixpkgs.nixlore.dev>
In-Reply-To: <19834.rc84758083@nixpkgs.nixlore.dev>
References: <19834@nixpkgs.nixlore.dev> <19834.rc84758083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19834#discussion_r84872088
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
> @@ -40,12 +41,19 @@ let
> [...]
>    layout = if taggedLayout then "tagged" else "system";
>  
> +  libcxxflags = if enableLibcxx then
> +                  "-nostdinc++ -I${llvmPackages.libcxx}/include/c++/v1"
> +                else
> +                  "";
> +
>    cflags = if enablePIC && enableExceptions then

Actually, testing something else: using stdenv=libcxxStdenv might be a better alternative...  see #19832
