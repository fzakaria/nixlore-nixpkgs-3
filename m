From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remove old GStreamer
Date: Fri, 04 May 2018 13:33:58 +0000
Message-ID: <39975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39975
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`comm -23 <(git grep -l gstreamer | sort) <(git grep -l gst_all_1 | sort)`

False positives are crossed out:

- [x] ~~`nixos/modules/services/x11/desktop-managers/plasma5.nix`~~
- [x] `pkgs/applications/audio/banshee/default.nix` – there is [unstable version](http://ftp.gnome.org/pub/GNOME/sources/banshee/2.9/banshee-2.9.1.news) from 2014 that supports GStreamer 1.0 but it still depends on other deprecated libraries – **drop**
- [x] `pkgs/applications/audio/transcribe/default.nix` – recent version supports GStreamer 1.0 https://www.seventhstring.com/xscribe/download_linux.html` – **upgrade** – cc @michalrus
- [x] `pkgs/applications/graphics/draftsight/default.nix` – cc @Hodapp87 – 2018 release seems to still use GStreamer 0.10 we will need to drop it
- [x] ~~`pkgs/applications/kde/kdenlive.nix`~~
- [x] ~~`pkgs/applications/misc/pdfpc/default.nix`~~
- [x] ~~`pkgs/applications/misc/workrave/default.nix`~~
- [x] `pkgs/applications/misc/xneur/0.8.nix` – @7c6f434c do you still use this?
- [x] `pkgs/applications/misc/xneur/default.nix` – 0.20 supports gst1 – **update**
- [x] `pkgs/applications/networking/browsers/firefox-bin/default.nix`
- [x] `pkgs/applications/networking/browsers/firefox/common.nix` – apparently firefox has been removed https://bugzilla.mozilla.org/show_bug.cgi?id=1234092
- [x] `pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix`
- [x] `pkgs/applications/networking/browsers/tor-browser-bundle/default.nix`
- [x] `pkgs/applications/networking/browsers/vivaldi/default.nix` – @otwieracz @nequissimus https://github.com/NixOS/nixpkgs/pull/93367
- [x] `pkgs/applications/networking/instant-messengers/baresip/default.nix` – supports gst1
- [x] ~~`pkgs/applications/networking/instant-messengers/gajim/default.nix`~~
- [x] `pkgs/applications/networking/instant-messengers/zoom-us/default.nix` – cc @danbst
- [x] `pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix` probably unnecessary since gst support was removed in 2015
- [x] `pkgs/applications/networking/mailreaders/thunderbird/default.nix`
- [x] ~~`pkgs/applications/networking/remote/freerdp/default.nix`~~
- [x] `pkgs/applications/video/miro/gconf.patch` – abandoned – **drop**
- [x] ~~`pkgs/applications/video/pitivi/default.nix`~~
- [x] `pkgs/applications/video/qstopmotion/default.nix` – does not use gstreamer since 2.3.1
- [x] ~~`pkgs/desktops/xfce/applications/xfce4-mixer.nix`~~ – deleted
- [x] `pkgs/desktops/xfce/applications/xfce4-volumed.nix` unmaintained **drop** cc @YegorTimoshenko
- [x] ~~`pkgs/desktops/xfce/core/tumbler.nix`~~
- [x] ~~`pkgs/development/compilers/orc/default.nix`~~
- [x] ~~`pkgs/development/libraries/farstream/default.nix`~~
- [x] ~~`pkgs/development/libraries/gstreamer/bad/default.nix`~~
- [x] ~~`pkgs/development/libraries/gstreamer/base/default.nix`~~
- [x] ~~`pkgs/development/libraries/gstreamer/core/default.nix`~~
- [x] ~~`pkgs/development/libraries/gstreamer/core/setup-hook.sh`~~
- [x] ~~`pkgs/development/libraries/gstreamer/default.nix`~~
- [x] ~~`pkgs/development/libraries/gstreamer/ges/default.nix`~~
- [x] ~~`pkgs/development/libraries/gstreamer/good/default.nix`~~
- [ ] `pkgs/development/libraries/gstreamer/legacy/gnonlin/default.nix`
- [ ] `pkgs/development/libraries/gstreamer/legacy/gst-ffmpeg/default.nix`
- [ ] `pkgs/development/libraries/gstreamer/legacy/gst-plugins-bad/default.nix`
- [ ] `pkgs/development/libraries/gstreamer/legacy/gst-plugins-base/default.nix`
- [ ] `pkgs/development/libraries/gstreamer/legacy/gst-plugins-good/default.nix`
- [ ] `pkgs/development/libraries/gstreamer/legacy/gst-plugins-ugly/default.nix`
- [ ] `pkgs/development/libraries/gstreamer/legacy/gst-python/default.nix`
- [ ] `pkgs/development/libraries/gstreamer/legacy/gstreamer/default.nix`
- [ ] `pkgs/development/libraries/gstreamer/legacy/gstreamermm/default.nix`
- [ ] `pkgs/development/libraries/gstreamer/legacy/gstreamer/setup-hook.sh`
- [ ] `pkgs/development/libraries/gstreamer/legacy/qt-gstreamer/default.nix`
- [x] ~~`pkgs/development/libraries/gstreamer/libav/default.nix`~~
- [x] ~~`pkgs/development/libraries/gstreamer/rtsp-server/default.nix`~~
- [x] ~~`pkgs/development/libraries/gstreamer/ugly/default.nix`~~
- [x] ~~`pkgs/development/libraries/gstreamer/vaapi/default.nix`~~
- [x] ~~`pkgs/development/libraries/gstreamer/validate/default.nix`~~
- [x] ~~`pkgs/development/libraries/gtkd/paths.d`~~
- [x] `pkgs/development/libraries/libcanberra/default.nix` – references the old gstreamer but apparently only supports the new one
- [x] ~~`pkgs/development/libraries/phonon/backends/gst-plugin-paths.patch`~~
- [x] `pkgs/development/libraries/qt-4.x/4.8/default.nix` – **build without multimedia support**
- [x] ~~`pkgs/development/libraries/qt-5/5.10/default.nix`~~
- [x] ~~`pkgs/development/libraries/qt-5/5.6/default.nix`~~
- [x] ~~`pkgs/development/libraries/qt-5/5.9/default.nix`~~
- [x] ~~`pkgs/development/libraries/qt-5/modules/qtmultimedia.nix`~~
- [x] `pkgs/development/libraries/wxwidgets/2.8/default.nix` – **drop**
- [x] `pkgs/development/libraries/wxwidgets/2.9/default.nix` – **drop**
- [x] `pkgs/development/libraries/wxwidgets/3.0/default.nix` support from [3.1.0](https://wxwidgets.org/news/2016/02/wxwidgets-3.1.0-released/)
- [x] ~~`pkgs/development/python-modules/gst-python/default.nix`~~
- [x] ~~`pkgs/games/steam/runtime-generated.nix`~~ – uses vendored version
- [x] ~~`pkgs/misc/emulators/wine/default.nix`~~
- [x] ~~`pkgs/servers/home-assistant/component-packages.nix`~~
- [x] ~~`pkgs/tools/audio/liquidsoap/full.nix`~~
- [x] `pkgs/tools/graphics/swfdec/default.nix` – dead – **drop** or build without gstreamer
- [x] ~~`pkgs/tools/graphics/wkhtmltopdf/default.nix`~~
- [ ] `pkgs/top-level/aliases.nix`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39975
