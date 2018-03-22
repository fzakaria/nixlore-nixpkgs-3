From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] [WIP] mingw-w64 for haskell cross compilation with ghc.
Date: Thu, 22 Mar 2018 14:12:40 +0000
Message-ID: <37254.rc176433831@nixpkgs.nixlore.dev>
In-Reply-To: <37254.rc176387772@nixpkgs.nixlore.dev>
References: <37254@nixpkgs.nixlore.dev> <37254.rc176387772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37254#discussion_r176433831
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/head.nix b/pkgs/development/compilers/ghc/head.nix
> @@ -15,16 +15,26 @@
> [...]
>    # platform). Static libs are always built.
> -  enableShared ? true
> +  #
> +  # We don't do this by default if target != host, or if we target windows.
> +  enableShared ? (targetPlatform == hostPlatform && !targetPlatform.isWindows)
> +
> +, # Whetherto build terminfo.
> +  enableTerminfo ? !targetPlatform.isWindows

It only disables it in some cross build "flavour"s, which we don't have to use as-is.  Works for me building cross-aarch64-musl and such.  Anyway sounds like you're saying windows in particular shouldn't use this, which I'll take your word for.
