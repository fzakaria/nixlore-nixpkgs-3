From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ffmpeg-full: 2.8.5 -> 3.0
Date: Thu, 10 Mar 2016 22:37:23 +0000
Message-ID: <13822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13822
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- Built on platform(s): OSX
  ###### More

For OS X, I disabled a few more options to keep the build simpler and quicker:
```
    ffmpeg-full = callPackage (<nixpkgs> + /pkgs/development/libraries/ffmpeg-full) {
      libXv = null;
      libXfixes = null;
      openglExtlib = false;
      ffplayProgram = false;
      SDL = null;

      # The following need to be fixed on Darwin
      frei0r = if stdenv.isDarwin then null else frei0r;
      game-music-emu = if stdenv.isDarwin then null else game-music-emu;
      libjack2 = if stdenv.isDarwin then null else libjack2;
      libmodplug = if stdenv.isDarwin then null else libmodplug;
      libvpx = if stdenv.isDarwin then null else libvpx;
      openal = if stdenv.isDarwin then null else openal;
      libpulseaudio = if stdenv.isDarwin then null else libpulseaudio;
      samba = if stdenv.isDarwin then null else samba;
      vid-stab = if stdenv.isDarwin then null else vid-stab;
      x265 = if stdenv.isDarwin then null else x265;
      xavs = if stdenv.isDarwin then null else xavs;
      inherit (darwin.apple_sdk.frameworks) Cocoa CoreServices;
    };
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13822
base-commit: 329addf0b3e4c58f258031757ec110f0e1fdce23
