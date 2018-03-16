From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] arrow-cpp: init at 0.8.0
Date: Fri, 16 Mar 2018 23:37:39 +0000
Message-ID: <37196.rc175236874@nixpkgs.nixlore.dev>
In-Reply-To: <37196.rc175236510@nixpkgs.nixlore.dev>
References: <37196@nixpkgs.nixlore.dev> <37196.rc175236510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37196#discussion_r175236874
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rapidjson/default.nix b/pkgs/development/libraries/rapidjson/default.nix
> @@ -13,14 +13,16 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ pkgconfig cmake ];
>  
> -  # detected by gcc7
> -  NIX_CFLAGS_COMPILE = [ "-Wno-error=implicit-fallthrough" ];
> +  preConfigure = ''
> +    substituteInPlace CMakeLists.txt --replace "-Werror" ""

We could add
```-Wno-error=zero-as-null-pointer-constant``` and ```-Wno-error=shadow``` to use with modern clang, but what is the point? Compilers will get more sophisticated diagnostics, there will be more warnings and it's not like we actually going to fix any of the code. So we should just let developers compile with ```-Werror```
