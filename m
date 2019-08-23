From: "alkeryn" <alkeryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrangel : init at 4.11.7
Date: Fri, 23 Aug 2019 21:34:21 +0000
Message-ID: <67357.rc317309272@nixpkgs.nixlore.dev>
In-Reply-To: <67357.rc317290629@nixpkgs.nixlore.dev>
References: <67357@nixpkgs.nixlore.dev> <67357.rc317290629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67357#discussion_r317309272
X-GitHub-Login: alkeryn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/sdrangel/default.nix b/pkgs/applications/radio/sdrangel/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +assert pulseaudioSupport -> libpulseaudio != null;
> +
> +let
> +  qtlibs = [
> +    qtbase qtwebsockets qtmultimedia wrapQtAppsHook
> +  ];
> +  fftwlibs = [
> +    fftw fftwFloat fftwLongDouble fftwSinglePrec

with just fftw it didn't worked and i added them all out of lazyness i could try removing the others
