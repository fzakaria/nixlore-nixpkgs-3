From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Initial stab at making X11 a configurable dependency of intel-media-drivers
Date: Sun, 12 Jul 2020 12:59:29 +0000
Message-ID: <73277.rc453313616@nixpkgs.nixlore.dev>
In-Reply-To: <73277.rc453313309@nixpkgs.nixlore.dev>
References: <73277@nixpkgs.nixlore.dev> <73277.rc453313309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73277#discussion_r453313616
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/intel-media-driver/default.nix b/pkgs/development/libraries/intel-media-driver/default.nix
> @@ -1,6 +1,6 @@
>  { stdenv, fetchFromGitHub
>  , cmake, pkgconfig
> -, libva, libpciaccess, intel-gmmlib, libX11
> +, libva, libpciaccess, intel-gmmlib, libX11, config

Possible alternatives (common in nixpkgs): `libX11 ? null` (might be the best variant?) or `withX11 ? false`

Note: This change is debatable, I'm not really familiar with `nixpkgs.config` but AFAIK it isn't really intended for package specific options (only global ones like X11/PulseAudio/etc. support). From a quick search I only found [this](https://github.com/NixOS/nixpkgs/issues/12877#issuecomment-289131194) though.
