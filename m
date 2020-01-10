From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blender: fix on darwin
Date: Fri, 10 Jan 2020 16:09:05 +0000
Message-ID: <77359.rc365309414@nixpkgs.nixlore.dev>
In-Reply-To: <77359.rc365215891@nixpkgs.nixlore.dev>
References: <77359@nixpkgs.nixlore.dev> <77359.rc365215891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77359#discussion_r365309414
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -23,22 +24,53 @@ stdenv.mkDerivation rec {
> [...]
>      ++ optional colladaSupport opencollada;
>  
>    postPatch =
> -    ''
> +    if stdenv.isDarwin then ''
> +      : > build_files/cmake/platform/platform_apple_xcode.cmake
> +      substituteInPlace source/creator/CMakeLists.txt \
> +        --replace '${"$"}{LIBDIR}/python' \

```
nix-repl> ''              '''${test}'           ''
error: undefined variable 'test' at (string):1:22

nix-repl> ''              '${"$"}{test}'           ''
"'${test}'           "
```
