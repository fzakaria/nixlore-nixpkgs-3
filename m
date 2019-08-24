From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrangel : init at 4.11.7
Date: Sat, 24 Aug 2019 09:17:58 +0000
Message-ID: <67357.rc317351470@nixpkgs.nixlore.dev>
In-Reply-To: <67357.patch.a98de94a13bd@nixpkgs.nixlore.dev>
References: <67357@nixpkgs.nixlore.dev> <67357.patch.a98de94a13bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67357#discussion_r317351470
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/sdrangel/default.nix b/pkgs/applications/radio/sdrangel/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    sha256 = "05vijflnydl10l0h7ib6pwi06fmg6k740vcbkm0g5293s2z85j14";
> +    fetchSubmodules = false;
> +  };
> +  nativeBuildInputs = [ cmake pkgconfig ];
> +  buildInputs = [
> +    glew opencv3 libusb boost libopus limesuite libav libiio libpulseaudio
> +    qtbase qtwebsockets qtmultimedia wrapQtAppsHook
> +    fftw fftwFloat

Do you really need `fftw`? It provides double precision FFTs, which usually not used in SDR applications.
