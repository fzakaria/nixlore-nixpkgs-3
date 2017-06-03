From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin-stdenv: remove python dependencies
Date: Sat, 03 Jun 2017 11:14:59 +0000
Message-ID: <26310.rc119984788@nixpkgs.nixlore.dev>
In-Reply-To: <26310.rc119984534@nixpkgs.nixlore.dev>
References: <26310@nixpkgs.nixlore.dev> <26310.rc119984534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26310#discussion_r119984788
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/4/clang/default.nix b/pkgs/development/compilers/llvm/4/clang/default.nix
> @@ -45,7 +49,8 @@ let
>        sed -i '1s,^,find_package(Sphinx REQUIRED)\n,' docs/CMakeLists.txt
>      '';
>  
> -    outputs = [ "out" "man" "python" ];
> +    outputs = [ "out" "python" ]
> +      ++ stdenv.lib.optional enableManpages "man";

yes, the second commit introduces rebuilds. this is not the only thing
