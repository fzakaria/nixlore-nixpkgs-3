From: "umazalakain" <umazalakain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xonotic: audio does not work
Date: Fri, 26 May 2017 09:37:28 +0000
Message-ID: <26117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26117
X-GitHub-Login: umazalakain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Xonotic is unable to reproduce any audio, with both the SDL and the GLX versions.

### Steps to reproduce

Build and execute `xonotic-sdl` or `xonotic-glx`. The game menu will open. Music should be playing, but it is not. Running with `SDL_AUDIODRIVER=pulse` doesn't make any difference.

## Technical details

* System: NixOS 17.03.1152.22da5d0246 (Gorilla) 
* Nix version: 1.11.8
* Nixpkgs version: 17.09pre107447.685bfcee63
* Sandboxing enabled: false

Relevant `xonotic-glx` logs:

```
S_Startup: initializing sound output format: 48000Hz, 16 bit, 2 channels...
Wanted audio Specification:
        Channels  : 2
        Format    : 0x8010
        Frequency : 48000
        Samples   : 2048
Obtained audio specification:
        Channels  : 2
        Format    : 0x8010
        Frequency : 48000
        Samples   : 1024
Sound format: 48000Hz, 2 channels, 16 bits per sample
CDAudio_Init: No CD in player.
Can't get initial CD volume
CD Audio Initialized
Could not load BGM track.
```

Relevant `xonotic-sdl` logs:

```
S_Startup: initializing sound output format: 48000Hz, 16 bit, 2 channels...
SndSys_Init: using the ALSA module
SndSys_Init: PCM device is "default"
Sound format: 48000Hz, 2 channels, 16 bits per sample
CDAudio_Init: No CD in player.
Can't get initial CD volume
CD Audio Initialized
NetWM fullscreen: actually using resolution 1280x800
Could not load BGM track.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26117
