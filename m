From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdenlive stores absolute path to melt in configuration file
Date: Thu, 30 Mar 2017 22:13:52 +0000
Message-ID: <24489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24489
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

From `~/.config/kdenliverc`:
```
[env]
...
mltpath[$e]=/nix/store/jfr123xr49bvaibnj2s7z9cp0xgv8lav-mlt-6.2.0/share/mlt/profiles/
rendererpath[$e]=/nix/store/jfr123xr49bvaibnj2s7z9cp0xgv8lav-mlt-6.2.0/bin/melt
```

Using an outdated version of melt can cause rendering to fail. (I got some obscure error message about xcb.)

Somehow kdenlive uses ffmpeg from /run/current-system:
```
ffmpegpath[$e]=/run/current-system/sw/bin/ffmpeg
ffprobepath[$e]=/run/current-system/sw/bin/ffprobe
```
This is not perfect either but a lot more likely to work. I guess it picks up ffmpeg from $PATH, so maybe melt should be included in $PATH as well as a workaround.

### Steps to reproduce

Run kdenlive and check config file `~/.config/kdenliverc`.

## Technical details

* System: 17.03.git.925a617

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24489
