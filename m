From: "nioncode" <nioncode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken cmake file with Qt5.10 full
Date: Thu, 27 Jun 2019 20:13:52 +0000
Message-ID: <40706.c506493557@nixpkgs.nixlore.dev>
In-Reply-To: <40706@nixpkgs.nixlore.dev>
References: <40706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40706#issuecomment-506493557
X-GitHub-Login: nioncode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@viric This is still broken for me. Does it work for you? I can't build a GUI application for months and have to go through a VM all the time, which is a pita:
```
CMake Error at /nix/store/phh2xpfr93d6gf136f8f6m76qwsvckrv-qt-full-5.11.3/lib/cmake/Qt5Gui/Qt5GuiConfig.cmake:13 (message):
  The imported target "Qt5::Gui" references the file

     "/nix/store/bnjabqcfd05dwynjcw8ic8rjwfjiqwa5-qtbase-5.11.3-bin/lib/qt-5.11/plugins/imageformats/libqicns.so"

  but this file does not exist.  Possible reasons include:

  * The file was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and contained

     "/nix/store/phh2xpfr93d6gf136f8f6m76qwsvckrv-qt-full-5.11.3/lib/cmake/Qt5Gui/Qt5Gui_QICNSPlugin.cmake"

  but not all the files it references.

Call Stack (most recent call first):
  /nix/store/phh2xpfr93d6gf136f8f6m76qwsvckrv-qt-full-5.11.3/lib/cmake/Qt5Gui/Qt5GuiConfig.cmake:155 (_qt5_Gui_check_file_exists)
  /nix/store/phh2xpfr93d6gf136f8f6m76qwsvckrv-qt-full-5.11.3/lib/cmake/Qt5Gui/Qt5Gui_QICNSPlugin.cmake:4 (_populate_Gui_plugin_properties)
  /nix/store/phh2xpfr93d6gf136f8f6m76qwsvckrv-qt-full-5.11.3/lib/cmake/Qt5Gui/Qt5GuiConfig.cmake:163 (include)
  /nix/store/phh2xpfr93d6gf136f8f6m76qwsvckrv-qt-full-5.11.3/lib/cmake/Qt5Widgets/Qt5WidgetsConfig.cmake:87 (find_package)
  CardManager/lib/CMakeLists.txt:6 (find_package)
```

EDIT: Switching from 18.09 to 19.03 on my dev machine made the compilation work again, so I guess this is fixed in 19.03, but broken in 18.09.
