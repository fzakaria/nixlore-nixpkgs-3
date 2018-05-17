From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] ghc, haskell-infra: Improve cross-compilation
Date: Thu, 17 May 2018 08:44:04 +0000
Message-ID: <40642.rc188880540@nixpkgs.nixlore.dev>
In-Reply-To: <40642.rc188867038@nixpkgs.nixlore.dev>
References: <40642@nixpkgs.nixlore.dev> <40642.rc188867038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40642#discussion_r188880540
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.4.2.nix b/pkgs/development/compilers/ghc/8.4.2.nix
> @@ -24,7 +24,12 @@
>    # platform). Static libs are always built.
>    enableShared ? !targetPlatform.useAndroidPrebuilt
>  
> +, # Whetherto build terminfo.
> +  enableTerminfo ? !targetPlatform.isWindows
> +
>  , version ? "8.4.2"
> +, ghcFlavour ? ""

will do.
