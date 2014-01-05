From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Configurable FFmpeg expression, fdk-aac library, license fixes
Date: Sun, 05 Jan 2014 15:10:40 +0000
Message-ID: <1461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1461
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These commits do several things:
- Add `ffmpeg_configurable`, a configurable expression for FFmpeg styled after `vim_configurable`. Otherwise, it's difficult to configure an FFmpeg expression for users who want the command line tool in their environment.
- Add the `fdk-aac` library, a high-quality AAC codec implementation from Android.
- Allow `ffmpeg_2` and `ffmpeg_configurable` to use the `fdk-aac` library. This is disabled by default because:
- FFmpeg is GPLv2+ unless `fdk-aac` or `faac` are enabled, in which case it is non-free and unredistributable.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1461
base-commit: 1d11a242b3b6ecc7698483891f4c8b72124bf148
