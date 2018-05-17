From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] ghc, haskell-infra: Improve cross-compilation
Date: Thu, 17 May 2018 07:46:24 +0000
Message-ID: <40642.rc188865622@nixpkgs.nixlore.dev>
In-Reply-To: <40642.patch.4b480942851d@nixpkgs.nixlore.dev>
References: <40642@nixpkgs.nixlore.dev> <40642.patch.4b480942851d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40642#discussion_r188865622
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/head.nix b/pkgs/development/compilers/ghc/head.nix
> @@ -15,16 +15,26 @@
> [...]
> +  # We don't do this by default if target != host, or if we target windows.
> +  enableShared ? (targetPlatform == hostPlatform && !targetPlatform.isWindows && !targetPlatform.useAndroidPrebuilt)
> +
> +, # Whetherto build terminfo.
> +  enableTerminfo ? !targetPlatform.isWindows
>  
>  , version ? "8.5.20180118"
> +, ghcRevision ? "e1d4140be4d2a1508015093b69e1ef53516e1eb6"

Is it really necessary to parameterize all aspects of the `src` attribute as function arguments? I would assume that few people actually mess with these settings, and those who want to can easily override the `src` attribute as a whole.
