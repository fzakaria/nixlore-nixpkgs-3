From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtchan: Fixes build from Qt upgrade.
Date: Wed, 05 Sep 2018 02:35:14 +0000
Message-ID: <46082.c418580273@nixpkgs.nixlore.dev>
In-Reply-To: <46082@nixpkgs.nixlore.dev>
References: <46082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46082#issuecomment-418580273
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46082&attempt_id=498af18c-141e-4d37-b7df-8e6f157ecca8)

Attempted: qtchan

Partial log (click to expand)
```
clang++ -c -pipe -stdlib=libc++ -O2 -O3 -std=gnu++11 -Wall -W -fPIC -DQT_USE_QSTRINGBUILDER -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -isystem /nix/store/hj3nr3ab7xss7g0a8nyj4f8yysy7250d-qtbase-5.11.1-dev/include/QtWidgets -isystem /nix/store/hj3nr3ab7xss7g0a8nyj4f8yysy7250d-qtbase-5.11.1-dev/include/QtGui -isystem /nix/store/hj3nr3ab7xss7g0a8nyj4f8yysy7250d-qtbase-5.11.1-dev/include/QtNetwork -isystem /nix/store/hj3nr3ab7xss7g0a8nyj4f8yysy7250d-qtbase-5.11.1-dev/include/QtCore -I. -I/nix/store/5wgzqjpki4xnn9vw1nvfshkpbdlddmwi-apple-framework-OpenGL/Library/Frameworks/OpenGL.framework/Headers -I/nix/store/h9n23fgzmxbi0337n0b9zzh8cbsgh1fv-apple-framework-AGL/Library/Frameworks/AGL.framework/Headers -I. -I/nix/store/hj3nr3ab7xss7g0a8nyj4f8yysy7250d-qtbase-5.11.1-dev/mkspecs/macx-clang -o moc_threadformcontext.o moc_threadformcontext.cpp
clang++ -stdlib=libc++ -o qtchan main.o mainwindow.o threadform.o clickablelabel.o boardtab.o netcontroller.o threadtab.o post.o postform.o filter.o overlay.o threadtabhelper.o treemodel.o treeitem.o settings.o boardtabhelper.o captcha.o threadinfo.o chans.o you.o notificationtray.o treeview.o notificationview.o archivetab.o threadformcontext.o qrc_files.o moc_mainwindow.o moc_threadform.o moc_clickablelabel.o moc_boardtab.o moc_netcontroller.o moc_threadtab.o moc_postform.o moc_overlay.o moc_threadtabhelper.o moc_treeitem.o moc_treemodel.o moc_settings.o moc_boardtabhelper.o moc_captcha.o moc_threadinfo.o moc_notificationtray.o moc_treeview.o moc_notificationview.o moc_archivetab.o moc_threadformcontext.o   -lQt5Widgets -L/lib -framework DiskArbitration -framework IOKit -lQt5Gui -lQt5Network -lQt5Core -framework OpenGL -framework AGL
installing
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/4hjcqi3zg4iibf5igzqrhms01yrf8b0y-qtchan-0.100/bin
patching script interpreter paths in /nix/store/4hjcqi3zg4iibf5igzqrhms01yrf8b0y-qtchan-0.100
postPatchMkspecs
postPatchMkspecs
/nix/store/4hjcqi3zg4iibf5igzqrhms01yrf8b0y-qtchan-0.100
```
