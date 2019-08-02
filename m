From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotify: 1.0.96.181 -> 1.1.10.546
Date: Fri, 02 Aug 2019 21:26:29 +0000
Message-ID: <65602.c517849042@nixpkgs.nixlore.dev>
In-Reply-To: <65602@nixpkgs.nixlore.dev>
References: <65602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65602#issuecomment-517849042
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No specific config, just [enabling pulseaudio](https://github.com/timokau/dotfiles/blob/ec689329c269ebde9c9e3b12fdf3021b62a39120/nixos/configuration.nix#L219). `hw:0,0` doesn't work.

I can play a file with `aplay -D default file.wav` (but setting default as `APULSE_PLAYBACK_DEVICE` doesn't work, which is why you changed it to `plug:dmix`). When I use `aplay -D plug:dmix file.wav` I get

```
ALSA lib pcm_dmix.c:1108:(snd_pcm_dmix_open) unable to open slave
aplay: main:828: audio open error: Device or resource busy
```


Curiously enough @asj124's fix works for me. So maybe we don't need apulse at all but just `libpulseaudio`?
