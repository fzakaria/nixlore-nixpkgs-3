From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multicompiler: add multicompiler package
Date: Thu, 01 Mar 2018 14:34:22 +0000
Message-ID: <30632.rc171576247@nixpkgs.nixlore.dev>
In-Reply-To: <30632.patch.e79de6709af9@nixpkgs.nixlore.dev>
References: <30632@nixpkgs.nixlore.dev> <30632.patch.e79de6709af9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30632#discussion_r171576247
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/multicompiler/default.nix b/pkgs/development/compilers/multicompiler/default.nix
> @@ -0,0 +1,140 @@
> [...]
> +
> +    patches =
> +      pkgs.stdenv.lib.optionals (!pkgs.stdenv.isDarwin) [./fix-llvm-config.patch ];
> +
> +    postPatch = ''
> +      #sed -i -e 's/Args.hasArg(options::OPT_nostdlibinc)/true/' lib/Driver/Tools.cpp
> +      #sed -i -e 's/DriverArgs.hasArg(options::OPT_nostdlibinc)/true/' lib/Driver/ToolChains.cpp
> +    '';

Please look at current LLVM/Clang 3.5 expressions and sync this to match updates/fixes there.
