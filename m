From: "rkoe" <rkoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pulseaudio: no sound on USB-speaker until reconnecting USB-speaker
Date: Sun, 24 Feb 2019 13:57:10 +0000
Message-ID: <56297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56297
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm using an external speaker with volume controls: The speaker is connected via 3.5mm jack, the volume controls of the speaker are connected via USB (Class "Audio", SubClass "Control Device").

With ALSA / without `hardware.pulseaudio.enable = true;` in configuration.nix, sound works well. Except in Firefox, which needs pulseaudio to play sound. So, to play sounds in Firefox, pulseaudio has to be enabled.

With `hardware.pulseaudio.enable = true;`, and disconnected USB-speaker, sound works, too.
But with connected USB-speaker, there's no sound at all. Only if I *re-connect* the speaker-volume-buttons to USB, sound gets enabled for the *currently running audio stream*. If I stop the audio stream (e.g. stop mpv) and start a new one or jump to a different position in running a Youtube-video in Firefox, the sound is gone again until I reconnect the volume-buttons to USB (again).

So, every time I start some audio/video or jump to a different location in a Youtube-video, I have to reconnect my USB-speaker to get some sound.

### Steps to reproduce

- use external speaker with USB-volume-buttons 
- play some audio -> everything works well
- set `hardware.pulseaudio.enable = true;` in configuration.nix
- nixos-rebuild switch
- play any audio (e.g. via mpv or a Youtube video on firefox) -> no sound
- reconnect the USB-speaker/USB-volumen-buttons -> sound
- stop audio, start audio -> no sound
- reconnect the USB-speaker/USB-volumen-buttons -> sound

## Technical details

- USB-volume-buttons: Class "Audio", SubClass "Control Device"
- system: `"x86_64-linux"`
- host os: `Linux 4.14.102, NixOS, 18.09.2253.753f58d9a42 (Jellyfish)`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.0.4`
- channels(root): `"nixos-18.09.2253.753f58d9a42"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56297
