From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] [WIP] mingw-w64 for haskell cross compilation with ghc.
Date: Tue, 01 May 2018 02:59:13 +0000
Message-ID: <37254.rc185159379@nixpkgs.nixlore.dev>
In-Reply-To: <37254.rc176668854@nixpkgs.nixlore.dev>
References: <37254@nixpkgs.nixlore.dev> <37254.rc176668854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37254#discussion_r185159379
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/head.nix b/pkgs/development/compilers/ghc/head.nix
> @@ -15,16 +15,26 @@
> [...]
>    enableRelocatedStaticLibs ? targetPlatform != hostPlatform
>  
>  , # Whether to build dynamic libs for the standard library (on the target
>    # platform). Static libs are always built.
> -  enableShared ? true
> +  #
> +  # We don't do this by default if target != host, or if we target windows.
> +  enableShared ? (targetPlatform == hostPlatform && !targetPlatform.isWindows)

`enable*` is about how the *current* package is linked. I think this does just that. That this also affects how GHCi works is just a side affect due to GHCi's fragile interpretation.
