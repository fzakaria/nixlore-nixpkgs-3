From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waybar: init at 0.4.0
Date: Mon, 04 Feb 2019 20:28:59 +0000
Message-ID: <54627.rc253633178@nixpkgs.nixlore.dev>
In-Reply-To: <54627.rc253090650@nixpkgs.nixlore.dev>
References: <54627@nixpkgs.nixlore.dev> <54627.rc253090650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54627#discussion_r253633178
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/waybar/default.nix b/pkgs/applications/misc/waybar/default.nix
> @@ -0,0 +1,43 @@
> +{ stdenv, fetchFromGitHub, meson, pkgconfig, ninja
> +, wayland, wlroots, gtkmm3, libinput, libsigcxx, jsoncpp, fmt
> +, traySupport  ? true,  libdbusmenu-gtk3
> +, pulseSupport ? false, libpulseaudio
> +, nlSupport    ? true,  libnl
> +, swaySupport  ? false, sway-beta

I settled for a compromise: Enable sway support by default, as it is the only compositor supported at the moment, and enable pulseaudio, if it is enabled in the nixpkgs config (as a lot of expression in nixpkgs seem to do it).
