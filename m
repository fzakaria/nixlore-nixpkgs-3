From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix android prebuilt ghc [Fixes #40194]
Date: Mon, 25 Jun 2018 18:10:08 +0000
Message-ID: <40210.rc197891020@nixpkgs.nixlore.dev>
In-Reply-To: <40210.patch.9dadb9e3cb20@nixpkgs.nixlore.dev>
References: <40210@nixpkgs.nixlore.dev> <40210.patch.9dadb9e3cb20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40210#discussion_r197891020
X-GitHub-Login: matthewbauer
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

Did you ever get this to build a valid .apk? I think we need shared here for the Haskell activity stuff to link. Maybe it worked for you though?
