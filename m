From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Get rid of gcc-cross-wrapper
Date: Tue, 02 Apr 2019 15:27:22 +0000
Message-ID: <26007.rc271364420@nixpkgs.nixlore.dev>
In-Reply-To: <26007.rc240432085@nixpkgs.nixlore.dev>
References: <26007@nixpkgs.nixlore.dev> <26007.rc240432085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26007#discussion_r271364420
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -45,6 +45,12 @@ let
>  
>    default_cxx_stdlib_compile=optionalString (targetPlatform.isLinux && !(cc.isGNU or false))
>      "-isystem $(echo -n ${cc.gcc}/include/c++/*) -isystem $(echo -n ${cc.gcc}/include/c++/*)/$(${cc.gcc}/bin/gcc -dumpmachine)";
> +
> +  dashlessTarget = stdenv.lib.replaceStrings ["-"] ["_"] targetPlatform.config;

This is mitigated by the fact that we can use llvm for cross now. I think we could just the same compiler for cross compilation as we do in stdenv.
