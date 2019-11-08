From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotifyd: 0.2.19 -> 0.2.20 (mpris enabled)
Date: Fri, 08 Nov 2019 17:59:46 +0000
Message-ID: <73042.rc344296691@nixpkgs.nixlore.dev>
In-Reply-To: <73042.patch.da2ff94ce709@nixpkgs.nixlore.dev>
References: <73042@nixpkgs.nixlore.dev> <73042.patch.da2ff94ce709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73042#discussion_r344296691
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotifyd/default.nix b/pkgs/applications/audio/spotifyd/default.nix
> @@ -2,33 +2,35 @@
> [...]
> -  cargoSha256 = "0pqxqd5dyw9mjclrqkxzfnzsz74xl4bg0b86v5q6kc0a91zd49b9";
> +  cargoSha256 = "1h3fis47hmxvppiv1icjhgp48nd46gayfcmzfjs34q6jask90n0w";
>  
>    cargoBuildFlags = [
>      "--no-default-features"
>      "--features"
> -    "${stdenv.lib.optionalString withALSA "alsa_backend,"}${stdenv.lib.optionalString withPulseAudio "pulseaudio_backend,"}${stdenv.lib.optionalString withPortAudio "portaudio_backend,"}"
> +    "${stdenv.lib.optionalString withALSA "alsa_backend,"}${stdenv.lib.optionalString withPulseAudio "pulseaudio_backend,"}${stdenv.lib.optionalString withPortAudio "portaudio_backend,"}${stdenv.lib.optionalString withDBUS "dbus_mpris, dbus_keyring,"}"

I believe there should be no space between features.
```
error: Found argument 'dbus_keyring,' which wasn't expected, or isn't valid in this context
```

```suggestion
    "${stdenv.lib.optionalString withALSA "alsa_backend,"}${stdenv.lib.optionalString withPulseAudio "pulseaudio_backend,"}${stdenv.lib.optionalString withPortAudio "portaudio_backend,"}${stdenv.lib.optionalString withDBUS "dbus_mpris,dbus_keyring,"}"
```
