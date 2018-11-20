From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add traverso: init at 0.49.5
Date: Tue, 20 Nov 2018 17:03:57 +0000
Message-ID: <50747.rc235089438@nixpkgs.nixlore.dev>
In-Reply-To: <50747.rc234817471@nixpkgs.nixlore.dev>
References: <50747@nixpkgs.nixlore.dev> <50747.rc234817471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50747#discussion_r235089438
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/traverso/default.nix b/pkgs/applications/audio/traverso/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +                  portaudio qtbase wavepack ];
> +
> +  cmakeFlags = [ "-DWANT_PORTAUDIO=1" "-DWANT_PULSEAUDIO=0" "-DWANT_MP3_ENCODE=1" ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Cross-platform multitrack audio recording and audio editing suite";
> +    homepage = http://traverso-daw.org/;
> +    license = licenses.lgpl2;

Was not aware of the ability to provide a list of licenses. That's cool! Fixed.
