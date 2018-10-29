From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quaternion: 0.0.9.2 -> 0.0.9.3
Date: Mon, 29 Oct 2018 14:56:04 +0000
Message-ID: <49318.c433941797@nixpkgs.nixlore.dev>
In-Reply-To: <49318@nixpkgs.nixlore.dev>
References: <49318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49318#issuecomment-433941797
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw some segfaults in my initial testing, but currently can't reproduce. Digging them out of `coredumpctl` shows the following:

```
Thread 1 (Thread 0x7f146361d780 (LWP 18516)):
#0  0x00007f1460026be0 in raise () from /nix/store/g2yk54hifqlsjiha3szr4q3ccmdzyrdv-glibc-2.27/lib/libc.so.6
#1  0x00007f1460027dc1 in abort () from /nix/store/g2yk54hifqlsjiha3szr4q3ccmdzyrdv-glibc-2.27/lib/libc.so.6
#2  0x00007f1460d604eb in QMessageLogger::fatal(char const*, ...) const () from /nix/store/lfxkhh1nnxvkdjmznwb1irdvxivsakam-qtbase-5.11.1/lib/libQt5Core.so.5
#3  0x00007f144d0beeac in ?? () from /nix/store/hihhjc4lpibcpd95p8dbr31wlfbgmx76-qtbase-5.11.1-bin/lib/qt-5.11/plugins/xcbglintegrations/libqxcb-glx-integration.so
#4  0x00007f144d0bc317 in ?? () from /nix/store/hihhjc4lpibcpd95p8dbr31wlfbgmx76-qtbase-5.11.1-bin/lib/qt-5.11/plugins/xcbglintegrations/libqxcb-glx-integration.so
#5  0x00007f1452684db1 in QXcbIntegration::createPlatformOpenGLContext(QOpenGLContext*) const ()
   from /nix/store/hihhjc4lpibcpd95p8dbr31wlfbgmx76-qtbase-5.11.1-bin/lib/qt-5.11/plugins/platforms/../../../../../lfxkhh1nnxvkdjmznwb1irdvxivsakam-qtbase-5.11.1/lib/libQt5XcbQpa.so.5
#6  0x00007f14618d2d1f in QOpenGLContext::create() () from /nix/store/lfxkhh1nnxvkdjmznwb1irdvxivsakam-qtbase-5.11.1/lib/libQt5Gui.so.5
#7  0x00007f144d0bf6d0 in ?? () from /nix/store/hihhjc4lpibcpd95p8dbr31wlfbgmx76-qtbase-5.11.1-bin/lib/qt-5.11/plugins/xcbglintegrations/libqxcb-glx-integration.so
#8  0x00007f144d0bfd19 in ?? () from /nix/store/hihhjc4lpibcpd95p8dbr31wlfbgmx76-qtbase-5.11.1-bin/lib/qt-5.11/plugins/xcbglintegrations/libqxcb-glx-integration.so
#9  0x00007f14626c86a5 in QSGRenderLoop::instance() () from /nix/store/1b4wlsgsvbp9v735sf6v7hlk3iyf3c23-qtdeclarative-5.11.1/lib/libQt5Quick.so.5
#10 0x00007f146273a20a in QQuickWindowPrivate::init(QQuickWindow*, QQuickRenderControl*) () from /nix/store/1b4wlsgsvbp9v735sf6v7hlk3iyf3c23-qtdeclarative-5.11.1/lib/libQt5Quick.so.5
#11 0x00007f14627cb3cd in QQuickView::QQuickView(QWindow*) () from /nix/store/1b4wlsgsvbp9v735sf6v7hlk3iyf3c23-qtdeclarative-5.11.1/lib/libQt5Quick.so.5
#12 0x00000000004a06c6 in ChatRoomWidget::ChatRoomWidget(QWidget*) ()
#13 0x000000000048cb1f in MainWindow::MainWindow() ()
#14 0x000000000046edd5 in main ()
```

Since it looks like a general Qt setup problem, I put it down to Qt being weird on NixOS.

Keep in mind since it's a Qt package, it does have to be installed to work properly, if you don't, you get warnings about:

```
Rendering QML with QQuickView
qrc:/qml/Timeline.qml:3:1: module "QtQuick.Controls.Styles" is not installed
qrc:/qml/Timeline.qml: module "QtQuick" is not installed
qrc:/qml/Timeline.qml:1:1: module "QtQuick" is not installed
qrc:/qml/Timeline.qml:4:1: module "QtQuick.Layouts" is not installed
qrc:/qml/Timeline.qml:2:1: module "QtQuick.Controls" is not installed
qrc:/qml/Timeline.qml:3:1: module "QtQuick.Controls.Styles" is not installed
```
