From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [19.09] chromium: 81.0.4044.113 -> 81.0.4044.122 (backport)
Date: Wed, 22 Apr 2020 12:33:02 +0000
Message-ID: <85760.rc412940598@nixpkgs.nixlore.dev>
In-Reply-To: <85760.rc412897239@nixpkgs.nixlore.dev>
References: <85760@nixpkgs.nixlore.dev> <85760.rc412897239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85760#discussion_r412940598
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/browser.nix b/pkgs/applications/networking/browsers/chromium/browser.nix
> @@ -80,6 +80,6 @@ mkChromiumDerivation (base: rec {
>      platforms = platforms.linux;
>      hydraPlatforms = if channel == "stable" then ["aarch64-linux" "x86_64-linux"] else [];
>      timeout = 172800; # 48 hours
> -    broken = channel == "dev";
> +    broken = channel != "stable";

yeah, I just thought in that case it might be helpful, if people stumble over it and don't immediately check `git blame`.
