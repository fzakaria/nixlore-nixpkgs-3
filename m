From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mpv + youtube-dl: Failed to initialize a decoder for codec 'av1'
Date: Thu, 31 Jan 2019 13:59:07 +0000
Message-ID: <54990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54990
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
YouTube has recently begun serving some videos as AV1. Today I came across one that looks like it can't be decoded by ffmpeg.
Using just youtube-dl to download the same video, I'm seemingly served a VP9 version. Strange.

### Steps to reproduce
```
$ nix run -f https://github.com/NixOS/nixpkgs/archive/e6293287f6f44af22b478ee852461345174a0a01.tar.gz mpv -c mpv "https://www.youtube.com/watch?v=MRqWaRMFsPs"
Driver 'opengl' has been replaced with 'gpu'!
Driver 'opengl' has been replaced with 'gpu'!
Playing: https://www.youtube.com/watch?v=MRqWaRMFsPs
 (+) Video --vid=1 (*) (av1 1280x720 25.000fps)
 (+) Audio --aid=1 --alang=eng (*) 'DASH audio' (opus 2ch 48000Hz) (external)
Failed to initialize a decoder for codec 'av1'.
Video: no video


Exiting... (Errors when loading file)
```


## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.20.5, NixOS, 19.03pre167858.f2a1a4e93be (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.03pre167858.f2a1a4e93be"`
 - channels(rschuetz): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54990
