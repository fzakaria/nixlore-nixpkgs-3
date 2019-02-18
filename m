From: "husnoo" <husnoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken cmake file with Qt5.10 full
Date: Mon, 18 Feb 2019 22:46:42 +0000
Message-ID: <40706.c464910255@nixpkgs.nixlore.dev>
In-Reply-To: <40706@nixpkgs.nixlore.dev>
References: <40706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40706#issuecomment-464910255
X-GitHub-Login: husnoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's back...

```
Linux heisenbug 4.19.23 #1-NixOS SMP Fri Feb 15 08:09:54 UTC 2019 x86_64 GNU/Linux
$ nix --version
nix (Nix) 2.1.3
$ nixos-version 
18.09.2203.9bd45dddf81 (Jellyfish)

CMake Error at /nix/store/1shkzgz3vpymq4igismi28wl7gsyi3zy-qt-full-5.11.1/lib/cmake/Qt5Gui/Qt5GuiConfig.cmake:13 (message):
  The imported target "Qt5::Gui" references the file

     "/nix/store/mlsgfqvixginx8wjzs6k64bz930ascl0-qtbase-5.11.1-bin/lib/qt-5.11/plugins/imageformats/libqicns.so"

  but this file does not exist.  Possible reasons include:

  * The file was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and contained

     "/nix/store/1shkzgz3vpymq4igismi28wl7gsyi3zy-qt-full-5.11.1/lib/cmake/Qt5Gui/Qt5Gui_QICNSPlugin.cmake"

  but not all the files it references.

Call Stack (most recent call first):
  /nix/store/1shkzgz3vpymq4igismi28wl7gsyi3zy-qt-full-5.11.1/lib/cmake/Qt5Gui/Qt5GuiConfig.cmake:155 (_qt5_Gui_check_file_exists)
  /nix/store/1shkzgz3vpymq4igismi28wl7gsyi3zy-qt-full-5.11.1/lib/cmake/Qt5Gui/Qt5Gui_QICNSPlugin.cmake:4 (_populate_Gui_plugin_properties)
  /nix/store/1shkzgz3vpymq4igismi28wl7gsyi3zy-qt-full-5.11.1/lib/cmake/Qt5Gui/Qt5GuiConfig.cmake:163 (include)
  /nix/store/1shkzgz3vpymq4igismi28wl7gsyi3zy-qt-full-5.11.1/lib/cmake/Qt5Widgets/Qt5WidgetsConfig.cmake:87 (find_package)
  /nix/store/1shkzgz3vpymq4igismi28wl7gsyi3zy-qt-full-5.11.1/lib/cmake/Qt5/Qt5Config.cmake:28 (find_package)
  cmake/SearchForStuff.cmake:601 (find_package)
  CMakeLists.txt:147 (include)


-- Configuring incomplete, errors occurred!
```
