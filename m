From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iOS with xcode 11 cherry pick for 19.09
Date: Fri, 20 Dec 2019 06:32:17 +0000
Message-ID: <76070.rc360242929@nixpkgs.nixlore.dev>
In-Reply-To: <76070.patch.036cef94733d@nixpkgs.nixlore.dev>
References: <76070@nixpkgs.nixlore.dev> <76070.patch.036cef94733d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76070#discussion_r360242929
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.6.5.nix b/pkgs/development/compilers/ghc/8.6.5.nix
> @@ -10,7 +10,7 @@
>  , # GHC can be built with system libffi or a bundled one.
>    libffi ? null
>  
> -, useLLVM ? !stdenv.targetPlatform.isx86
> +, useLLVM ? !stdenv.targetPlatform.isx86 || (stdenv.targetPlatform.isMusl && stdenv.hostPlatform != stdenv.targetPlatform) || stdenv.targetPlatform.isiOS

It looks like you just copied this line from the `8.4.4.nix`, but if you know why `stdenv.targetPlatform.isMusl && stdenv.hostPlatform != stdenv.targetPlatform` is needed, it'd be really great to have a comment here.

Why is LLVM needed only when we're cross-compiling to musl?
