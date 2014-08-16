From: "nathanielbaxter" <nathanielbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Clementine bugfix and enhancements
Date: Sat, 16 Aug 2014 03:52:43 +0000
Message-ID: <3624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3624
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

clementine: wrap clementine to stop gst plugin related segfaults
clementine: Add libpulse support for playback via pulseaudio
clementine: Add gst_plugins_good as a dependancy
clementine: Add config options withGstPluginsBad and withGstPluginsUgly to enable relevant gstreamer plugin packages

The wrapping fixes a bug where clementine segfaults when searching for gst plugins, this means that it segfaults whenever you attempt to play audio.

While clementine can run without gst_plugins_good, it can't play audio, instead it gives error messages, added gst_plugins_good as a necessary dependency since the plugins are well maintained and make clementine functional, although the other gst plugin packages are needed for mp3's as well as certain other formats.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3624
base-commit: 42c31e08df76515776396a04b5cd5e5961298441
