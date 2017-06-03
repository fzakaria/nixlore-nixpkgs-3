From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin-stdenv: remove python dependencies
Date: Sat, 03 Jun 2017 10:57:19 +0000
Message-ID: <26310.rc119984534@nixpkgs.nixlore.dev>
In-Reply-To: <26310.patch.9e2aba35728d@nixpkgs.nixlore.dev>
References: <26310@nixpkgs.nixlore.dev> <26310.patch.9e2aba35728d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26310#discussion_r119984534
X-GitHub-Login: FRidh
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

I think this is going to cause a linux mass-rebuild as well, because the order of the outputs has changed.
