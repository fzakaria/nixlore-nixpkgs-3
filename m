From: "jflanglois" <jflanglois@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chromium: fix widevine
Date: Thu, 05 Sep 2019 22:00:13 +0000
Message-ID: <60833.rc321501740@nixpkgs.nixlore.dev>
In-Reply-To: <60833.rc321496345@nixpkgs.nixlore.dev>
References: <60833@nixpkgs.nixlore.dev> <60833.rc321496345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60833#discussion_r321501740
X-GitHub-Login: jflanglois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
> @@ -34,23 +36,71 @@ in let
> [...]
> +
>    suffix = if channel != "stable" then "-" + channel else "";
>  
>    sandboxExecutableName = chromium.browser.passthru.sandboxExecutableName;
>  
>    version = chromium.browser.version;
>  
> +  chromiumWV = let browser = chromium.browser; in if enableWideVine then

Ah now I remember, it's because `default.nix` introspects the derivation from `browser.nix` for `passthru.sandboxExecutableName`. I didn't want to try to re-expose everything, but perhaps you have a suggestion for how to deal with that.
