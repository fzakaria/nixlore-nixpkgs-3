From: "adamse" <adamse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: mention why ld.gold is disabled for musl libc
Date: Thu, 09 Apr 2020 14:41:17 +0000
Message-ID: <84809.rc406254690@nixpkgs.nixlore.dev>
In-Reply-To: <84809.rc406233818@nixpkgs.nixlore.dev>
References: <84809@nixpkgs.nixlore.dev> <84809.rc406233818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84809#discussion_r406254690
X-GitHub-Login: adamse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.1.nix b/pkgs/development/compilers/ghc/8.10.1.nix
> @@ -84,6 +84,8 @@ let
>  
>    targetCC = builtins.head toolsForTarget;
>  
> +  # ld.gold is disabled for musl libc due to https://sourceware.org/bugzilla/show_bug.cgi?id=23856
> +  # see #84670 and #49071 for more background.
>    useLdGold = targetPlatform.isLinux && !(targetPlatform.useLLVM or false) && !targetPlatform.isMusl;

Done
