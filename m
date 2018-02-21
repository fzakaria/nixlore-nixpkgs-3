From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mplayer no pulseaudio support available
Date: Wed, 21 Feb 2018 02:51:37 +0000
Message-ID: <35258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35258
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I want to setup mplayer to use pulseaudio directly, rather than through alsa and then pulseaudio. I set overrides i believe correctly. but the resulting mplayer does not seem to have the support for it. 
```
environment.systemPackages = with pkgs; [
mplayer
];

nixpkgs.config = {
  pulseaudio = true;
    mplayer = pkgs.mplayer.override {
      pulseSupport = true;
    };
  };
};
```
```
mplayer -ao pulse ~/phone/3653334524001_4157299288001_4156959672001.mp4 
MPlayer 1.3.0-5.4.0 (C) 2000-2016 MPlayer Team

Playing /home/betterlesson/phone/3653334524001_4157299288001_4156959672001.mp4.
libavformat version 57.25.100 (internal)
libavformat file format detected.
[mov,mp4,m4a,3gp,3g2,mj2 @ 0x55e9a50e9320]Protocol name not provided, cannot determine if input is local or a network protocol, buffers and access patterns cannot be configured optimally without knowing the protocol
[lavf] stream 0: video (h264), -vid 0
[lavf] stream 1: audio (aac), -aid 0, -alang und
VIDEO:  [H264]  1024x576  24bpp  29.970 fps  2499.3 kbps (305.1 kbyte/s)
==========================================================================
Opening video decoder: [ffmpeg] FFmpeg's libavcodec codec family
libavcodec version 57.24.102 (internal)
Selected video codec: [ffh264] vfm: ffmpeg (FFmpeg H.264)
==========================================================================
Clip info:
 major_brand: isom
 minor_version: 1
 compatible_brands: isomavc1mp42
 creation_time: 2015-04-07 01:03:24
Load subtitles in /home/betterlesson/phone/
==========================================================================
Opening audio decoder: [ffmpeg] FFmpeg/libavcodec audio decoders
AUDIO: 48000 Hz, 2 ch, floatle, 128.0 kbit/4.17% (ratio: 15998->384000)
Selected audio codec: [ffaac] afm: ffmpeg (FFmpeg AAC (MPEG-2/MPEG-4 Audio))
==========================================================================
No such audio driver 'pulse'
Could not open/initialize audio device -> no sound.
Audio: no sound
Starting playback...
Movie-Aspect is 1.78:1 - prescaling to correct movie aspect.
VO: [xv] 1024x576 => 1024x576 Planar YV12 
V:   3.2   0/  0  8%  1%  0.0% 0 0 

Exiting... (Quit)
```


## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.19, NixOS, 17.09.3023.c882c4dd55e (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(betterlesson): `""`
 - channels(mog): `""`
 - channels(root): `"nixos-17.09.3023.c882c4dd55e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35258
