From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm-4: small improvements on Darwin and elsewhere
Date: Sat, 18 Mar 2017 17:52:01 +0000
Message-ID: <24014.rc106786749@nixpkgs.nixlore.dev>
In-Reply-To: <24014.patch.2cb440df726b@nixpkgs.nixlore.dev>
References: <24014@nixpkgs.nixlore.dev> <24014.patch.2cb440df726b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24014#discussion_r106786749
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/4/clang/default.nix b/pkgs/development/compilers/llvm/4/clang/default.nix
> @@ -29,12 +29,23 @@ let
>        sed -i -e 's/DriverArgs.hasArg(options::OPT_nostdlibinc)/true/' lib/Driver/ToolChains.cpp
>      '';
>  
> +    outputs = [ "out" "python" ];

Are we splitting outputs by default nowadays? Should I include other outputs here?
