From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iOS with xcode 11 cherry pick for 19.09
Date: Fri, 03 Jan 2020 20:16:28 +0000
Message-ID: <76070.rc362946686@nixpkgs.nixlore.dev>
In-Reply-To: <76070.rc360242929@nixpkgs.nixlore.dev>
References: <76070@nixpkgs.nixlore.dev> <76070.rc360242929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76070#discussion_r362946686
X-GitHub-Login: matthewbauer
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

That was an oversight from rebasing, remove it now.
