From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: liferea can't play audio
Date: Fri, 27 Apr 2018 02:35:25 +0000
Message-ID: <39587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39587
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The RSS Reader has a feature to play podcasts, but it don't work.

### Steps to reproduce

1. start liferea
2. open "EscapePod" feed from examples
3. try to play any podcast

https://youtu.be/BisT8v6bzJk

console output:
```
Error: gst-core-error-quark: Your GStreamer installation is missing a plug-in. (12) gsturidecodebin.c(998): no_more_pads_full (): /GstPlayBin:player/GstURIDecodeBin:uridecodebin7:
no suitable plugins found:
gstdecodebin2.c(4600): gst_decode_bin_expose (): /GstPlayBin:player/GstURIDecodeBin:uridecodebin7/GstDecodeBin:decodebin7:
no suitable plugins found:
Missing decoder: MPEG-1 Layer 3 (MP3) (audio/mpeg, mpegversion=(int)1, mpegaudioversion=(int)1, layer=(int)3, rate=(int)44100, channels=(int)2, parsed=(boolean)true)

```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.35, NixOS, 18.03.132155.b50443b5c4a (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.1`
 - channels(davidak): `""`
 - channels(root): `"nixos-18.03, nixos-hardware, unstable-18.09pre133640.ea145b68a01"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39587
