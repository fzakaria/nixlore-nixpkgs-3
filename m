From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Qt Quick Designer is disabled in qtquick 3.2.x
Date: Sat, 08 Nov 2014 14:53:38 +0000
Message-ID: <4893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4893
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The designer tool for qml files is broken in recent qtsdk and qtcreator installs. It still works in 
5c0816567d6b99bd2ef7c8ae5744f80a6a0372c4 when installing qtsdk-3.1.0-qt-5.2.1. The ChangeLog for QtCreator 3.2.0 still mentions features for Qt Quick Designer, so it has not been discontinued and should work. The patches to upgrade Qt and QtCreator are very straightforward:
  059681bc5de74289ce8720a24008ee03f0035f5a
  46d0ebca70112c73f43a67799a6966a9c566a2d2
so this regression is puzzling.

How to reproduce:
- start qtcreator
- press ctrl-n and choose 'Qt Quick Application'
- fill in the wizard, now a new project is created and a file 'main.qml' is opened
- press 'Design'. This button is only enabled in qtcreator 3.1.0, in 3.2.0 it is not enabed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4893
