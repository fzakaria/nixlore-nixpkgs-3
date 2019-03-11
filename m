From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium (72): Add hardware video decoding using VAAPI
Date: Mon, 11 Mar 2019 03:45:18 +0000
Message-ID: <56973.rc264084803@nixpkgs.nixlore.dev>
In-Reply-To: <56973.patch.fb74cae28e5a@nixpkgs.nixlore.dev>
References: <56973@nixpkgs.nixlore.dev> <56973.patch.fb74cae28e5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56973#discussion_r264084803
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
> @@ -13,8 +13,11 @@
>  , cupsSupport ? true
>  , pulseSupport ? config.pulseaudio or stdenv.isLinux
>  , commandLineArgs ? ""
> +, VAAPISupport ? false, libva ? null

I maintain we would want to enable this by default in versions >72, otherwise almost noone would be able to use it given the extremely long compile times.
