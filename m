From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix android prebuilt ghc [Fixes #40194]
Date: Mon, 25 Jun 2018 23:55:51 +0000
Message-ID: <40210.rc197977180@nixpkgs.nixlore.dev>
In-Reply-To: <40210.rc197891020@nixpkgs.nixlore.dev>
References: <40210@nixpkgs.nixlore.dev> <40210.rc197891020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40210#discussion_r197977180
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.4.2.nix b/pkgs/development/compilers/ghc/8.4.2.nix
> @@ -22,7 +22,7 @@
>  
>  , # Whether to build dynamic libs for the standard library (on the target
>    # platform). Static libs are always built.
> -  enableShared ? true
> +  enableShared ? !targetPlatform.useAndroidPrebuilt

I believe the old stuff from `reflex-platform` used this and successfully built APKs. I did not try it with this branch though.
