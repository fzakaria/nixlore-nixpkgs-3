From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: support for libcxx and specific clang version
Date: Mon, 24 Oct 2016 18:55:07 +0000
Message-ID: <19834.rc84758083@nixpkgs.nixlore.dev>
In-Reply-To: <19834.patch.2970659bb1ec@nixpkgs.nixlore.dev>
References: <19834@nixpkgs.nixlore.dev> <19834.patch.2970659bb1ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19834#discussion_r84758083
X-GitHub-Login: Mic92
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

maybe this could be rewritten from scratch, because it already looks convoluted without this patch.

``` nix
cflags = ''${lib.optionalString enablePic "-fPIC"} ${lib.optionalString enableExceptions "-fexceptions"} ${lib.optionalString enableLibcxx "-nostdinc++ -I${llvmPackages.libcxx}/include/c++/v1"}''
linkflags = ...
cxxflags = ...
```

and then add those below, where cflags is used:

``` nix
 ''cflags="${cflags}" linkflags="${linkflags}" ...''
```

and alternative would be building a list using `lib.optional` and then joining it.
