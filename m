From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix android prebuilt ghc [Fixes #40194]
Date: Thu, 10 May 2018 04:09:41 +0000
Message-ID: <40210.rc187235501@nixpkgs.nixlore.dev>
In-Reply-To: <40210.rc187108950@nixpkgs.nixlore.dev>
References: <40210@nixpkgs.nixlore.dev> <40210.rc187108950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40210#discussion_r187235501
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/head.nix b/pkgs/development/compilers/ghc/head.nix
> @@ -22,7 +22,7 @@
>  
>  , # Whether to build dynamic libs for the standard library (on the target
>    # platform). Static libs are always built.
> -  enableShared ? true
> +  enableShared ? !targetPlatform.useAndroidPrebuilt

Ah and there are fewer GHCs now too, +1.
