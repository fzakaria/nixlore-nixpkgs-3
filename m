From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chromium: 60.0.3112.90 -> 61.0.3163.79 [security]
Date: Fri, 15 Sep 2017 17:40:40 +0000
Message-ID: <29335.rc139208730@nixpkgs.nixlore.dev>
In-Reply-To: <29335.patch.6141d8e6fdc1@nixpkgs.nixlore.dev>
References: <29335@nixpkgs.nixlore.dev> <29335.patch.6141d8e6fdc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29335#discussion_r139208730
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/browser.nix b/pkgs/applications/networking/browsers/chromium/browser.nix
> @@ -12,11 +12,10 @@ mkChromiumDerivation (base: rec {
>    sandboxExecutableName = "__chromium-suid-sandbox";
>  
>    installPhase = ''
> -    mkdir -p "$libExecPath/swiftshader"
> +    mkdir -p "$libExecPath/chromium"

Just `$libExecPath` is enough, because it [already contains `chromium`](https://github.com/bendlas/nixpkgs/blob/7b866fdff90c6400e3c82c45e7390adc4563eb91/pkgs/applications/networking/browsers/chromium/common.nix#L86), the reason this was `$libExecPath/swiftshader` is that `mkdir -p` already creates parent directories, which then includes `$out/libexec/chromium`.
