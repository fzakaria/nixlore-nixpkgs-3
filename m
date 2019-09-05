From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chromium: fix widevine
Date: Thu, 05 Sep 2019 21:27:31 +0000
Message-ID: <60833.rc321490857@nixpkgs.nixlore.dev>
In-Reply-To: <60833.patch.7d9578819bcd@nixpkgs.nixlore.dev>
References: <60833@nixpkgs.nixlore.dev> <60833.patch.7d9578819bcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60833#discussion_r321490857
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
> @@ -34,23 +36,71 @@ in let
> [...]
> +    nativeBuildInputs = [ patchelfUnstable ];
> +
> +    phases = [ "unpackPhase" "patchPhase" "installPhase" "checkPhase" ];
> +
> +    unpackCmd = let
> +      chan = if upstream-info.channel == "dev"    then "chrome-unstable"
> +        else if upstream-info.channel == "stable" then "chrome"
> +        else "chrome-${upstream-info.channel}";

Let's have the `"beta"` channel written out explicitly here, and throw an error for an unexpected channel.
