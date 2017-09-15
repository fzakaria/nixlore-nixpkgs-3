From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chromium: 60.0.3112.90 -> 61.0.3163.79 [security]
Date: Fri, 15 Sep 2017 17:47:29 +0000
Message-ID: <29335.rc139210226@nixpkgs.nixlore.dev>
In-Reply-To: <29335.rc139208909@nixpkgs.nixlore.dev>
References: <29335@nixpkgs.nixlore.dev> <29335.rc139208909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29335#discussion_r139210226
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/browser.nix b/pkgs/applications/networking/browsers/chromium/browser.nix
> @@ -12,11 +12,10 @@ mkChromiumDerivation (base: rec {
> [...]
>  
>    installPhase = ''
> -    mkdir -p "$libExecPath/swiftshader"
> +    mkdir -p "$libExecPath/chromium"
>      cp -v "$buildPath/"*.pak "$buildPath/"*.bin "$libExecPath/"
>      cp -v "$buildPath/icudtl.dat" "$libExecPath/"
>      cp -vLR "$buildPath/locales" "$buildPath/resources" "$libExecPath/"
> -    cp -v "$buildPath/swiftshader/"*.so "$libExecPath/swiftshader/"

Ah, sorry... missed your comment about swiftshader being integrated, nevertheless, please try if WebGL works, because we had that broken a few weeks ago already.
