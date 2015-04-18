From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Find a better pattern for using Nixpkgs config
Date: Sat, 18 Apr 2015 14:41:28 +0000
Message-ID: <7446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7446
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the config argument to nixpkgs is underutilized, and where it is in use, its kind of messy, so I'd like to see some documention for consistent use and more customibility in packages.

Starting with the MPD package, here is how its done and two ways I think it could be improved
#### How its done now
##### all-packages.nix

``` nix
{
  mpd = callPackage ../servers/mpd {
    aacSupport    = config.mpd.aacSupport or true;
    ffmpegSupport = config.mpd.ffmpegSupport or true;
  };
}
```
##### mpd/default.nix

``` nix
{ stdenv, fetchurl, pkgconfig, glib, systemd, boost
, alsaSupport ? true, alsaLib
, flacSupport ? true, flac
, vorbisSupport ? true, libvorbis
, madSupport ? true, libmad
, id3tagSupport ? true, libid3tag
, mikmodSupport ? true, libmikmod
, shoutSupport ? true, libshout
, sqliteSupport ? true, sqlite
, curlSupport ? true, curl
, audiofileSupport ? true, audiofile
, bzip2Support ? true, bzip2
, ffmpegSupport ? true, ffmpeg
, fluidsynthSupport ? true, fluidsynth
, zipSupport ? true, zziplib
, samplerateSupport ? true, libsamplerate
, mmsSupport ? true, libmms
, mpg123Support ? true, mpg123
, aacSupport ? true, faad2
, pulseaudioSupport ? true, pulseaudio
, jackSupport ? true, jack2
, gmeSupport ? true, game-music-emu
, icuSupport ? true, icu
}:
```
#### How defaults could be set in all-packages
##### all-packages.nix

``` nix
{
    findOpts = pkgName: opts: with builtins;
    let
      pkgConfig =
        if hasAttr pkgName config
        then getAttr pkgName config
        else { };
    in
    listToAttrs (map
      (name:
        { inherit name;
          value =
            if hasAttr name pkgConfig
            then getAttr name pkgConfig
            else getAttr name opts;
        }
      ) (attrNames opts));

  mpd = callPackage ../servers/mpd (findOpts "mpd" {
    aacSupport        = true;
    alsaSupport       = true;
    bzip2Support      = true;
    audiofileSupport  = true;
    clientSupport     = false; # Act as a proxy to another MPD instance.
    curlSupport       = true;
    ffmpegSupport     = true;
    fluidsynthSupport = true;
    flacSupport       = true;
    gmeSupport        = true;
    icuSupport        = true;
    id3tagSupport     = true;
    jackSupport       = config.jack or false;
    madSupport        = true;
    mikmodSupport     = true;
    mmsSupport        = true;
    mpg123Support     = true;
    opusSupport       = true;
    pulseaudioSupport = config.pulseaudio or true;
    samplerateSupport = true;
    shoutSupport      = true;
    sqliteSupport     = true;
    vorbisSupport     = true;
    zipSupport        = true;
  });
}
```
##### mpd/default.nix

``` nix
{ stdenv, fetchurl, pkgconfig, glib, systemd, boost
, alsaSupport, alsaLib
, flacSupport, flac
, vorbisSupport, libvorbis
, madSupport, libmad
, id3tagSupport, libid3tag
, mikmodSupport, libmikmod
, shoutSupport, libshout
, sqliteSupport, sqlite
, curlSupport, curl
, audiofileSupport, audiofile
, bzip2Support, bzip2
, ffmpegSupport, ffmpeg
, fluidsynthSupport, fluidsynth
, zipSupport, zziplib
, samplerateSupport, libsamplerate
, mmsSupport, libmms
, mpg123Support, mpg123
, aacSupport, faad2
, pulseaudioSupport, pulseaudio
, jackSupport, jack2
, gmeSupport, game-music-emu
, icuSupport, icu
, clientSupport, mpd_clientlib
, opusSupport, libopus
}:
```
### If defaults were expressed in the package function
##### all-packages.nix

``` nix
{
  config' = config // {
    findOpts = pkgName: opts: with builtins;
    let
      pkgConfig =
        if hasAttr pkgName config
        then getAttr pkgName config
        else { };
    in
    listToAttrs (map
      (name:
        { inherit name;
          value =
            if hasAttr name pkgConfig
            then getAttr name pkgConfig
            else getAttr name opts;
        }
      ) (attrNames opts));
  };

  mpd = callPackage ../servers/mpd { };
}
```
##### mpd/default.nix

``` nix
{ stdenv, config'
, fetchurl, pkgconfig, glib, systemd, boost
, alsaLib
, flac
, libvorbis
, libmad
, libid3tag
, libmikmod
, libshout
, sqlite
, curl
, audiofile
, bzip2
, ffmpeg
, fluidsynth
, zziplib
, libsamplerate
, libmms
, mpg123
, faad2
, pulseaudio
, jack2
, game-music-emu
, icu
}:

let
  opts = config'.findOpts "mpd" {
    aacSupport        = true;
    alsaSupport       = true;
    bzip2Support      = true;
    audiofileSupport  = true;
    clientSupport     = false; # Act as a proxy to another MPD instance.
    curlSupport       = true;
    ffmpegSupport     = true;
    fluidsynthSupport = true;
    flacSupport       = true;
    gmeSupport        = true;
    icuSupport        = true;
    id3tagSupport     = true;
    jackSupport       = config'.jack or false;
    madSupport        = true;
    mikmodSupport     = true;
    mmsSupport        = true;
    mpg123Support     = true;
    opusSupport       = true;
    pulseaudioSupport = config'.pulseaudio or true;
    samplerateSupport = true;
    shoutSupport      = true;
    sqliteSupport     = true;
    vorbisSupport     = true;
    zipSupport        = true;
  };

in with opts; stdenv.mkDerivation rec {
...
}
```

Anyone have other patterns that would work better?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7446
