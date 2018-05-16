From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmd,dtools,dub: 2.079.0 -> 2.079.1 and wrap ldc2 binary with $CC
Date: Wed, 16 May 2018 16:30:48 +0000
Message-ID: <40228.rc188690979@nixpkgs.nixlore.dev>
In-Reply-To: <40228.rc187786787@nixpkgs.nixlore.dev>
References: <40228@nixpkgs.nixlore.dev> <40228.rc187786787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40228#discussion_r188690979
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ldc/default.nix b/pkgs/development/compilers/ldc/default.nix
> @@ -158,14 +158,20 @@ let
> [...]
> +      ctest -V -R "lit-tests"
> +      # Run DMD testsuite.
> +      DMD_TESTSUITE_MAKE_ARGS=-j$NIX_BUILD_CORES ctest -V -R "dmd-testsuite"
>      '';
>  
> +    postInstall = ''
> +      wrapProgram $out/bin/ldc2 \
> +          --prefix PATH ":" "${stdenv.cc}/bin" \

Thanks, also changed it in the dmd package.
