From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxqt.qterminal segfaults after qt 5.10.1 update
Date: Thu, 01 Mar 2018 14:48:17 +0000
Message-ID: <36160.c369614754@nixpkgs.nixlore.dev>
In-Reply-To: <36160@nixpkgs.nixlore.dev>
References: <36160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36160#issuecomment-369614754
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually that backtrace looks familiar!

It appears to be the same as the one causing VirtualBox to crash (#36127):
```gdb
Thread 1 "VirtualBox" received signal SIGSEGV, Segmentation fault.
0x00007f1a07a415e6 in QXcbWindow::mapToGlobal(QPoint const&) const ()
   from /nix/store/31znblrlffsi4xrybpqlf426y6xfc7lx-qtbase-5.10.0-bin/lib/qt-5.10/plugins/platforms/../../../../../fyc641sfdmcvaj1kq6ng3flzxrh9ilfd-qtbase-5.10.0/lib/libQt5XcbQpa.so.5
(gdb) bt
#0  0x00007f1a07a415e6 in QXcbWindow::mapToGlobal(QPoint const&) const ()
   from /nix/store/31znblrlffsi4xrybpqlf426y6xfc7lx-qtbase-5.10.0-bin/lib/qt-5.10/plugins/platforms/../../../../../fyc641sfdmcvaj1kq6ng3flzxrh9ilfd-qtbase-5.10.0/lib/libQt5XcbQpa.so.5
#1  0x00007f1a0e8f11e2 in QWindow::flags() const () from /nix/store/bda68cmsaz7r8xfii8jsf2b0x3bpb3bj-qtbase-5.10.1/lib/libQt5Gui.so.5
#2  0x00007f1a0e124b33 in QWidgetPrivate::create_sys(unsigned long long, bool, bool) () from /nix/store/bda68cmsaz7r8xfii8jsf2b0x3bpb3bj-qtbase-5.10.1/lib/libQt5Widgets.so.5
#3  0x00007f1a0e1251ad in QWidget::create(unsigned long long, bool, bool) () from /nix/store/bda68cmsaz7r8xfii8jsf2b0x3bpb3bj-qtbase-5.10.1/lib/libQt5Widgets.so.5
#4  0x00007f1a0e1342e9 in QWidgetPrivate::init(QWidget*, QFlags<Qt::WindowType>) () from /nix/store/bda68cmsaz7r8xfii8jsf2b0x3bpb3bj-qtbase-5.10.1/lib/libQt5Widgets.so.5
#5  0x00007f1a0e149f43 in QDesktopWidget::QDesktopWidget() () from /nix/store/bda68cmsaz7r8xfii8jsf2b0x3bpb3bj-qtbase-5.10.1/lib/libQt5Widgets.so.5
#6  0x00007f1a0e0f386d in QApplication::desktop() () from /nix/store/bda68cmsaz7r8xfii8jsf2b0x3bpb3bj-qtbase-5.10.1/lib/libQt5Widgets.so.5
#7  0x00007f1a14934515 in UIDesktopWidgetWatchdog::updateHostScreenConfiguration(int) () from /nix/store/qn5w00ndzs12rc8gc9b6x75jih5p739x-virtualbox-5.2.8/libexec/virtualbox/VirtualBox.so
#8  0x00007f1a14934aef in UIDesktopWidgetWatchdog::prepare() () from /nix/store/qn5w00ndzs12rc8gc9b6x75jih5p739x-virtualbox-5.2.8/libexec/virtualbox/VirtualBox.so
#9  0x00007f1a1496f708 in VBoxGlobal::prepare() () from /nix/store/qn5w00ndzs12rc8gc9b6x75jih5p739x-virtualbox-5.2.8/libexec/virtualbox/VirtualBox.so
#10 0x00007f1a148e2dbb in TrustedMain () from /nix/store/qn5w00ndzs12rc8gc9b6x75jih5p739x-virtualbox-5.2.8/libexec/virtualbox/VirtualBox.so
#11 0x00007f1a2049b020 in __libc_start_main () from /nix/store/8229pink3d3h5zgb994gp5bkj4fyaz85-glibc-multi-2.26-131/lib/libc.so.6
#12 0x000000000040156a in _start ()
(gdb) 
```
