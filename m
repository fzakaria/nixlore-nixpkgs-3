From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrangel : init at 4.11.7
Date: Fri, 23 Aug 2019 20:33:28 +0000
Message-ID: <67357.rc317292382@nixpkgs.nixlore.dev>
In-Reply-To: <67357.patch.a98de94a13bd@nixpkgs.nixlore.dev>
References: <67357@nixpkgs.nixlore.dev> <67357.patch.a98de94a13bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67357#discussion_r317292382
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/sdrangel/default.nix b/pkgs/applications/radio/sdrangel/default.nix
> @@ -0,0 +1,91 @@
> +{stdenv, mkDerivation,fetchFromGitHub,
> +cmake, gcc, pkgconfig,glew,opencv3,libusb,libopus,
> +boost,qtbase,qtwebsockets,qtmultimedia,wrapQtAppsHook,
> +fftw,fftwFloat,fftwLongDouble,fftwSinglePrec,
> +limesuite,
> +ocl-icd,
> +pulseaudioSupport ? true,libpulseaudio,libav,libiio

It is OK to always have `pulseaudio`. I would not make it optional.
