From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvm-4/clang-4: Build and install man pages
Date: Fri, 19 May 2017 18:25:58 +0000
Message-ID: <25921.rc117545383@nixpkgs.nixlore.dev>
In-Reply-To: <25921.rc117530052@nixpkgs.nixlore.dev>
References: <25921@nixpkgs.nixlore.dev> <25921.rc117530052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25921#discussion_r117545383
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/4/clang/default.nix b/pkgs/development/compilers/llvm/4/clang/default.nix
> @@ -13,20 +13,32 @@ let
> [...]
>        sed -i -e 's/Args.hasArg(options::OPT_nostdlibinc)/true/' lib/Driver/Tools.cpp
>        sed -i -e 's/DriverArgs.hasArg(options::OPT_nostdlibinc)/true/' lib/Driver/ToolChains.cpp
> +
> +      # Patch for standalone doc building
> +      sed -i '1s,^,find_package(Sphinx REQUIRED)\n,' docs/CMakeLists.txt
>      '';
>  
>      outputs = [ "out" "python" ];

yes indeed, adding `"man"` to the outputs and copying them to `$man` instead.

1. without that every darwin user will end up with the manpages on their system, regardless if they installed it in a way that man can even find them.
2. having a separate output also allows users to install the manpages without polluting their global environment with the cc and clang binaries.

for example:
```nix
{ pkgs, ... }:
{
  environment.systemPackages = [ llvm.man clang.man ];
}
```
