From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotifyd: enable dbus features, fix playback issues
Date: Fri, 17 Jan 2020 20:09:28 +0000
Message-ID: <77853.rc368115812@nixpkgs.nixlore.dev>
In-Reply-To: <77853.rc367792878@nixpkgs.nixlore.dev>
References: <77853@nixpkgs.nixlore.dev> <77853.rc367792878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77853#discussion_r368115812
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotifyd/default.nix b/pkgs/applications/audio/spotifyd/default.nix
> @@ -1,10 +1,18 @@
> [...]
> -rustPlatform.buildRustPackage rec {
> +let
> +  features = ["dbus_mpris"
> +              "dbus_keyring"
> +             ]
> +             ++ stdenv.lib.optional withALSA "alsa_backend"
> +             ++ stdenv.lib.optional withPulseAudio "pulseaudio_backend"
> +             ++ stdenv.lib.optional withPortAudio "portaudio_backend";

:+1:
