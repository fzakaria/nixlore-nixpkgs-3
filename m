From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mpv: fix lua library paths and clean up
Date: Tue, 27 Feb 2018 17:19:39 +0000
Message-ID: <35885.rc170999567@nixpkgs.nixlore.dev>
In-Reply-To: <35885.rc170995757@nixpkgs.nixlore.dev>
References: <35885@nixpkgs.nixlore.dev> <35885.rc170995757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35885#discussion_r170999567
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -13,25 +13,25 @@
> [...]
>      libxkbcommon ? null
>  
> -, rubberbandSupport  ? !stdenv.isDarwin, rubberband ? null
> +, rubberbandSupport  ? true,  rubberband    ? null
>  , xineramaSupport    ? true,  libXinerama   ? null
>  , xvSupport          ? true,  libXv         ? null
>  , sdl2Support        ? true,  SDL2          ? null
> -, alsaSupport        ? !stdenv.isDarwin,  alsaLib       ? null

I moved these to the package call (in all-packages.nix) since there was a `waylandSupport = stdenv.isLinux;` there already.
