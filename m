From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] [WIP] mingw-w64 for haskell cross compilation with ghc.
Date: Fri, 23 Mar 2018 08:46:41 +0000
Message-ID: <37254.rc176668854@nixpkgs.nixlore.dev>
In-Reply-To: <37254.patch.ca6cf4a6375d@nixpkgs.nixlore.dev>
References: <37254@nixpkgs.nixlore.dev> <37254.patch.ca6cf4a6375d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37254#discussion_r176668854
X-GitHub-Login: peti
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

I believe that the description of this option is actually quite incorrect and misleading. Setting this to true has no effect on whether ghc builds shared libraries or not. Rather, it affects the code that's used by `ghci` to load compiled objects for interpretation. There's a good chance that this setting is completely ignored on Windows anyway. Could you please check whether the change you've made here is actually necessary?
