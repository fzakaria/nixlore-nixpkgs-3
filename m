From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: QtCreator missing QML modules (empty welcome screen)
Date: Thu, 03 Sep 2015 05:50:38 +0000
Message-ID: <9629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9629
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On release-15.09 (f9500fcaaee6e32c6ab8242e31f09af16c9b3fd8), I get this:

```
$ /nix/store/y93kl2kpsvqyhdzgkvcws1ahg5qjdvxn-qtcreator-3.4.2/bin/qtcreator
file:///nix/store/y93kl2kpsvqyhdzgkvcws1ahg5qjdvxn-qtcreator-3.4.2/share/qtcreator/welcomescreen/welcomescreen.qml:41:5: Type SideBar unavailable 
         SideBar { 
         ^
file:///nix/store/y93kl2kpsvqyhdzgkvcws1ahg5qjdvxn-qtcreator-3.4.2/share/qtcreator/welcomescreen/widgets/SideBar.qml:33:1: module "QtQuick.Layouts" is not installed 
     import QtQuick.Layouts 1.0 
     ^
qrc:/timeline/MainView.qml:32:1: module "QtQuick.Controls" is not installed
qrc:/timeline/MainView.qml:33:1: module "QtQuick.Controls.Styles" is not installed
qrc:/timeline/MainView.qml:32:1: module "QtQuick.Controls" is not installed
qrc:/timeline/MainView.qml:33:1: module "QtQuick.Controls.Styles" is not installed
QObject::connect: Cannot connect (null)::updateCursorPosition() to QmlProfiler::Internal::QmlProfilerTraceView::updateCursorPosition()
```

QtCreator does start, but the welcome screen is totally blank. Presumably because of the missing QML modules.

CC @ttuegel @akaWolf.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9629
