From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt4 deprecation tracking issue
Date: Thu, 19 Sep 2019 02:12:34 +0000
Message-ID: <33248.c532935353@nixpkgs.nixlore.dev>
In-Reply-To: <33248@nixpkgs.nixlore.dev>
References: <33248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33248#issuecomment-532935353
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  - [x] `pkgs/applications/graphics/djview/default.nix` is Qt4->Qt5: https://github.com/NixOS/nixpkgs/pull/69061
 - [x] `pkgs/applications/audio/picard/default.nix` is Qt5 already.
 - [x] ~~`pkgs/development/libraries/phonon/backends/gstreamer.nix`~~
 - [x] ~~`pkgs/development/libraries/phonon/backends/vlc.nix`~~
 - [x] ~~`pkgs/development/libraries/phonon/default.nix`~~
Phonon was adopted in 4.4, and was deprecated into 5.0 series. "Phonon in Qt will continue for the 4.x series, Qt has already replaced Phonon with QtMultimedia and QtMobility." So it is literally need to be deprecated with Qt4.

  - [x] ~`pkgs/development/libraries/gstreamer/legacy/qt-gstreamer/default.nix`~
  - [x] ~`pkgs/development/libraries/gstreamer/qt-gstreamer/default.nix`~
Last stable falls under compile error (something casted not right). I achieved the Qt5 build of last `qt-gstreamer` commit, they lazily (after a big gap of time) fixed the build there. Somewhere in 2018 project marked my contributors as unmaintained. Found out that this is a GNOME-related project, and observed they seems to have project `gstreamermm` supplying bindings to C++, no Qt. Both `qt-gstreamer`s we have are not depended upon in the repo or repology. So it it probably time to cut them, or I can publish last working version for antiquariat purposes.
