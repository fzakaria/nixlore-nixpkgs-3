From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvm-4/clang-4: Build and install man pages
Date: Fri, 19 May 2017 20:32:36 +0000
Message-ID: <25921.rc117569302@nixpkgs.nixlore.dev>
In-Reply-To: <25921.rc117530052@nixpkgs.nixlore.dev>
References: <25921@nixpkgs.nixlore.dev> <25921.rc117530052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25921#discussion_r117569302
X-GitHub-Login: dtzWill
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

Hmm, is there a good way to avoid including the manpages in stdenv but still include them when installing the compiler explicitly?

Looking into it, looks like [`cc-wrapper` propagates the `man` output](https://github.com/NixOS/nixpkgs/blob/7c8a060c09799eb2ee70c00aa695ff08e5f07c6f/pkgs/build-support/cc-wrapper/default.nix#L160) which I believe satisfies the "make available when explicitly installed" part of my question above.

Neat re:installing man pages globally without their binaries, I hadn't thought about that and it seems very useful indeed!

I'll make that change shortly, although I don't think i can check whether the Darwin stdenv ends up containing the man page or not.

(rebuilding, will push once it at least builds locally :))
