From: "amazari" <amazari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium (72): Add hardware video decoding using VAAPI
Date: Mon, 11 Mar 2019 15:57:42 +0000
Message-ID: <56973.rc264302736@nixpkgs.nixlore.dev>
In-Reply-To: <56973.rc264084803@nixpkgs.nixlore.dev>
References: <56973@nixpkgs.nixlore.dev> <56973.rc264084803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56973#discussion_r264302736
X-GitHub-Login: amazari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
> @@ -13,8 +13,11 @@
>  , cupsSupport ? true
>  , pulseSupport ? config.pulseaudio or stdenv.isLinux
>  , commandLineArgs ? ""
> +, VAAPISupport ? false, libva ? null

I have no strong opinion on that. Would create an alias (something like "chromium-vaapi") force the builders to cache a binary ?
Another solution would be to condition it on libva presence in `hardware.opengl.extraPackages`.
