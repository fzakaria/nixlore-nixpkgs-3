From: "jflanglois" <jflanglois@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chromium: fix widevine
Date: Thu, 05 Sep 2019 21:46:03 +0000
Message-ID: <60833.rc321497140@nixpkgs.nixlore.dev>
In-Reply-To: <60833.rc321496345@nixpkgs.nixlore.dev>
References: <60833@nixpkgs.nixlore.dev> <60833.rc321496345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60833#discussion_r321497140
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

This is probably an artifact of when I was playing around with things. I'll try moving it back into `browser.nix`.
