From: "amazari" <amazari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium (72): Add hardware video decoding using VAAPI
Date: Tue, 12 Mar 2019 11:58:49 +0000
Message-ID: <56973.rc264642111@nixpkgs.nixlore.dev>
In-Reply-To: <56973.rc264084803@nixpkgs.nixlore.dev>
References: <56973@nixpkgs.nixlore.dev> <56973.rc264084803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56973#discussion_r264642111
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

> Creating a separate alias would cause Hydra to build Chromium twice - probably not something we want, as the evaluations already take long enough.

Maybe. Anyway, I guess this decision is the package maintainers to make. @bendlas ?

> AFAIK it's not possible (and shouldn't be) to incorporate NixOS config values in Nix packages.
Indeed, I looked at it from a nixos centric pov. You're right.
