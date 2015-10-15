From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ffmpeg: 2.7.2 -> 2.8.1
Date: Thu, 15 Oct 2015 05:41:47 +0000
Message-ID: <10396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10396
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with `nix-build -A ffmpeg` and `nix-build -A ffmpeg-full`.

Looks like 2.6.x is still in use:

```
andy@nixos:~/dev/nixpkgs$ grep -RI ffmpeg_2_6
pkgs/applications/video/kodi/default.nix:  ffmpeg_2_6_4 = fetchurl {
pkgs/applications/video/kodi/default.nix:      cp ${ffmpeg_2_6_4} tools/depends/target/ffmpeg/ffmpeg-2.6.4-${rel}.tar.gz
pkgs/top-level/all-packages.nix:  ffmpeg_2_6 = callPackage ../development/libraries/ffmpeg/2.6.nix { };
```

But 2.7.x is not:

```
andy@nixos:~/dev/nixpkgs$ grep -RI ffmpeg_2_7
pkgs/top-level/all-packages.nix:  ffmpeg_2_7 = callPackage ../development/libraries/ffmpeg/2.7.nix { };
```

cc @codyopel
cc @Fuuzetsu

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10396
base-commit: f4dbf6d7c88b457a4476ff97f8c861e0a6540685
