From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qt gstreamer plugin does not work
Date: Sun, 16 Oct 2016 01:29:59 +0000
Message-ID: <19587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19587
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When developing a qt5 application using qtmultitmedia, this message is printed to stderr:
```
 defaultServiceProvider::requestService(): no service found for - "org.qt-project.qt.mediaplayer"
```
Maybe has something to do with that qt_gstreamer1 uses qt4? maybe could be updated to use qt5 instead?

My nix-shell looks like this:
```
with import <nixpkgs> {}; {
  tmpAoeu = stdenv.mkDerivation {
    name = "tmpAoeu";

    hardeningDisable = [ "all" ];
    buildInputs = [
      cmake
      qtcreator
      qt5.full
      gst_all_1.gstreamer
      gst_all_1.gst-plugins-base
      gst_all_1.gst-plugins-good
      gst_all_1.gst-plugins-ugly
      gst_all_1.gst-plugins-bad
      gst_all_1.gst-libav
      gst_plugins_base
      gst_plugins_bad
      gst_plugins_good
      gst_plugins_ugly
      qt_gstreamer1
    ];
  };
}
```
NixOS 17.03pre92039.adfcc2d (Gorilla)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19587
