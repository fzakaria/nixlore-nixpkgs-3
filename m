From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chromium: 60.0.3112.90 -> 61.0.3163.79 [security]
Date: Fri, 15 Sep 2017 19:13:36 +0000
Message-ID: <29335.rc139228974@nixpkgs.nixlore.dev>
In-Reply-To: <29335.rc139208909@nixpkgs.nixlore.dev>
References: <29335@nixpkgs.nixlore.dev> <29335.rc139208909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29335#discussion_r139228974
X-GitHub-Login: bendlas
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

yeah, that `cp` broke the build (because the source folder was empty), so I removed it. in research, I found that thing about swiftshader being integrated and it figured. I'll try WebGL, as soon as the build finishes.
