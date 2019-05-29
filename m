From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chromium: fix widevine
Date: Wed, 29 May 2019 19:06:04 +0000
Message-ID: <60833.rc288724150@nixpkgs.nixlore.dev>
In-Reply-To: <60833.patch.c28eb26100e2@nixpkgs.nixlore.dev>
References: <60833@nixpkgs.nixlore.dev> <60833.patch.c28eb26100e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60833#discussion_r288724150
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/browser.nix b/pkgs/applications/networking/browsers/chromium/browser.nix
> @@ -1,8 +1,47 @@
> [...]
> +    src = upstream-info.binary;
> +
> +    nativeBuildInputs = [ patchelfUnstable ];
> +
> +    phases = [ "unpackPhase" "patchPhase" "installPhase" "checkPhase" ];
> +
> +    unpackCmd = let
> +      chan = if upstream-info.channel == "dev"    then "chrome-unstable"

<s>Should this also have something to work on `beta`, or am I missing something?</s> never mind, I see the `else` condition now
