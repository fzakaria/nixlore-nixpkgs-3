From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mumble-1.2.19 doesn't compile
Date: Tue, 09 Jan 2018 16:35:48 +0000
Message-ID: <33655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33655
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
g++ -c -include release/mumble -pipe -std=c++98 -Wfatal-errors -fvisibility=hidden -Wshadow -Woverloaded-virtual -Wold-style-cast -Wconversion -Wsign-compare -Wall -Wextra -O2 -Wall -W -D_REENTRANT -DPLUGIN_PATH=/nix/store/5fxqkpif8bz3jw9xn4j60dswwap3x7i0-mumble-1.2.19/lib -DRESTRICT=__restrict__ -D_FORTIFY_SOURCE=2 -DMUMBLE_VERSION_STRING=1.2.19 -DMUMBLE_VERSION=1.2.19 -DMUMBLE -DNO_CRASH_REPORT -DUSE_OPUS -DUSE_ALSA -DUSE_OSS -DUSE_BONJOUR -DUSE_DBUS -DNO_UPDATE_CHECK -D_REENTRANT -DQT_NO_DEBUG -DQT_SVG_LIB -DQT_SQL_LIB -DQT_XML_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -DQT_SHARED -I/nix/store/s5q84h77qnkryg0gm4aw4mzgp9wh3bdv-qt-4.8.7/share/qt-4.8.7/mkspecs/linux-g++ -I. -I/nix/store/s5q84h77qnkryg0gm4aw4mzgp9wh3bdv-qt-4.8.7/include/QtCore -I/nix/store/s5q84h77qnkryg0gm4aw4mzgp9wh3bdv-qt-4.8.7/include/QtNetwork -I/nix/store/s5q84h77qnkryg0gm4aw4mzgp9wh3bdv-qt-4.8.7/include/QtGui -I/nix/store/s5q84h77qnkryg0gm4aw4mzgp9wh3bdv-qt-4.8.7/include/QtXml -I/nix/store/s5q84h77qnkryg0gm4aw4mzgp9wh3bdv-qt-4.8.7/include/QtSql -I/nix/store/s5q84h77qnkryg0gm4aw4mzgp9wh3bdv-qt-4.8.7/include/QtSvg -I/nix/store/s5q84h77qnkryg0gm4aw4mzgp9wh3bdv-qt-4.8.7/include -I/nix/store/s5q84h77qnkryg0gm4aw4mzgp9wh3bdv-qt-4.8.7/include/QtDBus -I../../src -I. -I../bonjour -I../../celt-0.7.0-src/libcelt -I/usr/lib/oss/include -Irelease -I/nix/store/2j61i2wlafhssc0gj6wn8xmchx7z8815-openssl-1.0.2n-dev/include -I/nix/store/6c9mvl7gvfy83vx1iyk43ayalgv7k7l5-speex-1.2rc2-dev/include -I/nix/store/avpgfr5x7imhvcr80jyk13liyab6z0jn-speexdsp-1.2rc3-dev/include -I/nix/store/d1k3lxqq1kwv29s61ggdsws5zhynq05v-libopus-1.2.1-dev/include/opus -I/nix/store/avcyki3vgnlmv8l4f9n19bxp4in6vj20-libsndfile-1.0.28-dev/include -I/nix/store/54qhn46gldqyassdn9i32hc1dkk7lnk5-xproto-7.0.31/include -I/nix/store/43bd89b2hnnmnxcn03jilr0pg00qkj50-libX11-1.6.5-dev/include -I/nix/store/vnijs33fcbzxqc2q55h48kwa7y4vsyyc-kbproto-1.0.7/include -I/nix/store/ci3228n0dazh9gxrf28987w6lpminldc-alsa-lib-1.1.5-dev/include -I/nix/store/ci3228n0dazh9gxrf28987w6lpminldc-alsa-lib-1.1.5-dev/include/alsa -I/nix/store/8zpw1i2kmqgqjrzwbz1jnxqr464ycsiv-avahi-0.7/include/avahi-compat-libdns_sd -I/nix/store/8zpw1i2kmqgqjrzwbz1jnxqr464ycsiv-avahi-0.7/include -I. -o release/AudioOutput.o AudioOutput.cpp
 CONFTEST: pm_message_t
AudioOutput.cpp: In member function 'bool AudioOutput::mix(void*, unsigned int)':
AudioOutput.cpp:365:37: warning: conversion to 'float' from '__gnu_cxx::__promote_2<int, float, double, float>::__type {aka double}' may alter its value [-Wfloat-conversion]
  const float adjustFactor = std::pow(10, -18.f / 20);
                             ~~~~~~~~^~~~~~~~~~~~~~~~
AudioOutput.cpp:434:82: error: no matching function for call to 'abs(float)'
     if (std::abs<float>(front[0] * top[0] + front[1] * top[1] + front[2] * top[2]) > 0.01f) {
                                                                                  ^
compilation terminated due to -Wfatal-errors.
```
### Steps to reproduce

Install mumble.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.10, NixOS, 18.03pre124015.f59a0f7f1a6 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre124947.33a4de2941d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33655
