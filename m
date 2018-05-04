From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Get rid of gnome2 package set
Date: Fri, 04 May 2018 13:41:20 +0000
Message-ID: <39976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39976
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is `gnome2` package set under desktops but we do not really have GNOME 2 desktop packaged – it just contains various outdated libraries. We should try to remove as much as we can and merge the rest into main namespace.

Generated with the folloeing `git grep -l GConf`

- [x] `nixos/modules/services/x11/window-managers/metacity.nix`
- [x] `pkgs/applications/audio/google-play-music-desktop-player/default.nix`
- [x] `pkgs/applications/audio/paprefs/default.nix` – https://bugs.freedesktop.org/show_bug.cgi?id=57743
- [x] `pkgs/applications/audio/spotify/default.nix`
- [x] `pkgs/applications/editors/android-studio/common.nix` #322831 
- [x] `pkgs/applications/editors/android-studio/default.nix`
- [x] `pkgs/applications/editors/typora/default.nix`
- [x] `pkgs/applications/graphics/pencil/default.nix`
- [x] `pkgs/applications/misc/airtame/default.nix`
- [x] `pkgs/applications/misc/gxneur/default.nix` – https://github.com/AndrewCrewKuznetsov/xneur-devel/issues/27
- [x] `pkgs/applications/misc/hyper/default.nix`
- [x] `pkgs/applications/misc/terminus/default.nix`
- [x] `pkgs/applications/misc/tomboy/default.nix`
- [x] `pkgs/applications/networking/browsers/chromium/common.nix`
- [x] `pkgs/applications/networking/browsers/opera/default.nix`
- [x] `pkgs/applications/networking/instant-messengers/discord/default.nix`
- [x] `pkgs/applications/networking/instant-messengers/franz/default.nix`
- [x] `pkgs/applications/networking/instant-messengers/messenger-for-desktop/default.nix`
- [x] `pkgs/applications/networking/instant-messengers/signal-desktop/beta.nix`
- [x] `pkgs/applications/networking/instant-messengers/signal-desktop/default.nix`
- [x] `pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix`
- [x] `pkgs/applications/networking/instant-messengers/slack/default.nix`
- [x] `pkgs/applications/networking/instant-messengers/stride/default.nix`
- [x] `pkgs/applications/networking/instant-messengers/wire-desktop/default.nix`
- [x] `pkgs/applications/networking/mailreaders/inboxer/default.nix`
- [x] `pkgs/applications/networking/mailreaders/nylas-mail-bin/default.nix`
- [x] `pkgs/applications/office/libreoffice/default.nix` - #68414
- [x] `pkgs/applications/office/libreoffice/still.nix`
- [x] `pkgs/applications/office/planner/default.nix`
- [x] `pkgs/applications/version-management/gitkraken/default.nix`
- [x] `pkgs/applications/video/coriander/default.nix` #322986
- [x] `pkgs/applications/video/webtorrent_desktop/default.nix`
- [x] `pkgs/applications/window-managers/xmonad/log-applet/default.nix`
- [x] `pkgs/desktops/gnome-2/bindings/gnome-python/default.nix`
- [ ] `pkgs/desktops/gnome-2/default.nix`
- [x] `pkgs/desktops/gnome-2/desktop/gnome-control-center/default.nix`
- [x] `pkgs/desktops/gnome-2/desktop/gnome-desktop/default.nix`
- [x] `pkgs/desktops/gnome-2/desktop/gnome-keyring/default.nix`
- [x] `pkgs/desktops/gnome-2/desktop/gnome-panel/default.nix`
- [x] `pkgs/desktops/gnome-2/desktop/gnome-settings-daemon/default.nix`
- [x] `pkgs/desktops/gnome-2/desktop/libgnomekbd/default.nix`
- [x] `pkgs/desktops/gnome-2/desktop/libgweather/default.nix`
- [x] `pkgs/desktops/gnome-2/desktop/mail-notification/default.nix`
- [x] `pkgs/desktops/gnome-2/desktop/metacity/default.nix`
- [ ] `pkgs/desktops/gnome-2/platform/GConf/default.nix`
- [x] `pkgs/desktops/gnome-2/platform/at-spi/default.nix`
- [x] `pkgs/desktops/gnome-2/platform/gconfmm/default.nix`
- [x] `pkgs/desktops/gnome-2/platform/gnome-vfs/default.nix` #322862
- [x] `pkgs/desktops/gnome-2/platform/gtkhtml/4.x.nix`
- [x] `pkgs/desktops/gnome-2/platform/gtkhtml/default.nix`
- [x] `pkgs/desktops/gnome-2/platform/libbonoboui/default.nix` #322862
- [x] `pkgs/desktops/gnome-2/platform/libgnome/default.nix` #322862
- [x] `pkgs/desktops/gnome-2/platform/libgnomeui/default.nix` #322862
- [x] `pkgs/desktops/gnome-3/core/gconf/default.nix`
- [x] `pkgs/desktops/gnome-3/devtools/nemiver/safe_ptr.patch`
- [x] `pkgs/development/compilers/openjdk/10.nix` https://github.com/NixOS/nixpkgs/issues/73246
- [x] `pkgs/development/compilers/openjdk/8.nix` #322599 
- [ ] `pkgs/development/haskell-modules/hackage-packages.nix`
- [x] `pkgs/development/libraries/geoclue/default.nix` – https://github.com/NixOS/nixpkgs/pull/43868
- [ ] `pkgs/development/libraries/gtk-sharp/2.0.nix`
- [x] `pkgs/development/libraries/gtk-sharp/3.0.nix`
- [x] `pkgs/development/libraries/libgksu/default.nix`
- [x] `pkgs/development/libraries/qt-4.x/4.8/default.nix` – https://github.com/NixOS/nixpkgs/issues/33248
- [x] `pkgs/development/libraries/qt-4.x/4.8/dlopen-gtkstyle.diff`
- [x] `pkgs/development/libraries/wxwidgets/wxGTK28.nix`
- [x] `pkgs/development/libraries/wxwidgets/wxGTK29.nix`
- [x] `pkgs/development/libraries/wxwidgets/wxGTK30.nix`
- [x] `pkgs/development/tools/react-native-debugger/default.nix`
- [x] `pkgs/development/tools/unity3d/default.nix`
- [x] `pkgs/development/web/insomnia/default.nix`
- [x] `pkgs/development/web/postman/default.nix`
- [x] `pkgs/games/gtetrinet/default.nix` #322986
- [x] `pkgs/games/steam/fhsenv.nix`
- [x] `pkgs/misc/emulators/mess/default.nix`
- [x] `pkgs/tools/filesystems/relfs/default.nix`
- [x] `pkgs/tools/misc/alarm-clock-applet/default.nix`
- [x] `pkgs/tools/misc/staruml/default.nix`
- [x] `pkgs/tools/misc/sweep-visualizer/default.nix`
- [x] `pkgs/tools/security/keybase/gui.nix`
- [ ] `pkgs/top-level/all-packages.nix`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39976
