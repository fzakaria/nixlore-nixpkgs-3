From: "dehaas-j" <dehaas-j@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] arduino: update to 1.6.0
Date: Sat, 07 Mar 2015 12:51:19 +0000
Message-ID: <6694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6694
X-GitHub-Login: dehaas-j
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My second attempt at updating Arduino to 1.6.0 incorporating the suggestions given by @bjornfor.

This commit updates arduino to 1.6.0. To this end it does the following:
- It adds unzip as a buildInput which is required during the
  "untar-unzip-download" build steps.
- Added readline, zlib and ncurses as dependencies. These are required
  by some precompiled binaries which are downloaded during the build
  process.  zlib is required by the avr-gcc toolchain. readline and
  ncurses by avrdude.
- installPhase now patches the RPATH of precompiled binaries so that the
  aforementioned additional runtime dependencies can be found. As bossac
  and libastylj.so require libstdc++.so.6, stdenv.cc.cc's library path
  is included.
- installPhase links ncurses.so.5 to libtinfo.so.5 inside a directory
  that's on avrdude_bin's LD_LIBRARY_PATH. libncurses provides the entry
  points that avrdude expects from libtinfo.
- If withGui == true, the .desktop file is copied to
  $out/share/applications.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6694
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
