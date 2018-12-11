From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dsview: init at 0.99
Date: Tue, 11 Dec 2018 18:04:31 +0000
Message-ID: <51796.rc240727462@nixpkgs.nixlore.dev>
In-Reply-To: <51796.patch.3facb3bf793b@nixpkgs.nixlore.dev>
References: <51796@nixpkgs.nixlore.dev> <51796.patch.3facb3bf793b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51796#discussion_r240727462
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/dsview/default.nix b/pkgs/applications/science/electronics/dsview/default.nix
> @@ -0,0 +1,89 @@
> +{ stdenv, fetchFromGitHub, pkgconfig, cmake, autoreconfHook,
> +glib, libzip, boost, libserialport, fftw, qtbase,
> +python3, check, libusb, libftdi, libudev, alsaLib,

`libudev` is not an available package. It currently is an alias to `udev` which is an alias to `systemd`, but you can't use the alias, you'd need to put it as `systemd` if you want to use it. Are you sure you need it? Looking at `libsigrok4dsl` in AUR, they don't use it: https://aur.archlinux.org/packages/libsigrok4dsl/
