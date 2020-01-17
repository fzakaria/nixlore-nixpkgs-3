From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotifyd: enable dbus features, fix playback issues
Date: Fri, 17 Jan 2020 06:59:58 +0000
Message-ID: <77853.rc367792878@nixpkgs.nixlore.dev>
In-Reply-To: <77853.patch.ebf359129097@nixpkgs.nixlore.dev>
References: <77853@nixpkgs.nixlore.dev> <77853.patch.ebf359129097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77853#discussion_r367792878
X-GitHub-Login: jtojnar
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

Could you please use the two space indentation as recommended by coding style:

```suggestion
  features = [
    "dbus_mpris"
    "dbus_keyring"
  ]
  ++ stdenv.lib.optional withALSA "alsa_backend"
  ++ stdenv.lib.optional withPulseAudio "pulseaudio_backend"
  ++ stdenv.lib.optional withPortAudio "portaudio_backend";
```
