From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix android prebuilt ghc [Fixes #40194]
Date: Wed, 09 May 2018 17:32:53 +0000
Message-ID: <40210.rc187117149@nixpkgs.nixlore.dev>
In-Reply-To: <40210.rc187108950@nixpkgs.nixlore.dev>
References: <40210@nixpkgs.nixlore.dev> <40210.rc187108950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40210#discussion_r187117149
X-GitHub-Login: ElvishJerricco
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

It's already applied to 8.4. No other GHC versions will be able to build for Android. It'd be better to have a "Not android" assertion in all the other GHCs. Want me to add this?
