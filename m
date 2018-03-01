From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxqt.qterminal segfaults after qt 5.10.1 update
Date: Thu, 01 Mar 2018 14:46:44 +0000
Message-ID: <36160.c369614274@nixpkgs.nixlore.dev>
In-Reply-To: <36160@nixpkgs.nixlore.dev>
References: <36160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36160#issuecomment-369614274
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this.  Here's the stack trace, FWIW:

```gdb
Thread 1 "qterminal" received signal SIGSEGV, Segmentation fault.
0x00007fffe646c5e6 in QXcbWindow::mapToGlobal(QPoint const&) const ()
   from /nix/store/31znblrlffsi4xrybpqlf426y6xfc7lx-qtbase-5.10.0-bin/lib/qt-5.10/plugins/platforms/../../../../../fyc641sfdmcvaj1kq6ng3flzxrh9ilfd-qtbase-5.10.0/lib/libQt5XcbQpa.so.5
(gdb) bt
#0  0x00007fffe646c5e6 in QXcbWindow::mapToGlobal(QPoint const&) const ()
   from /nix/store/31znblrlffsi4xrybpqlf426y6xfc7lx-qtbase-5.10.0-bin/lib/qt-5.10/plugins/platforms/../../../../../fyc641sfdmcvaj1kq6ng3flzxrh9ilfd-qtbase-5.10.0/lib/libQt5XcbQpa.so.5
#1  0x00007ffff63731e2 in QWindow::flags() const ()
   from /nix/store/bda68cmsaz7r8xfii8jsf2b0x3bpb3bj-qtbase-5.10.1/lib/libQt5Gui.so.5
#2  0x00007ffff6adeb33 in QWidgetPrivate::create_sys(unsigned long long, bool, bool) ()
   from /nix/store/bda68cmsaz7r8xfii8jsf2b0x3bpb3bj-qtbase-5.10.1/lib/libQt5Widgets.so.5
#3  0x00007ffff6adf1ad in QWidget::create(unsigned long long, bool, bool) ()
   from /nix/store/bda68cmsaz7r8xfii8jsf2b0x3bpb3bj-qtbase-5.10.1/lib/libQt5Widgets.so.5
#4  0x00007ffff6aebfc6 in QWidget::setVisible(bool) ()
   from /nix/store/bda68cmsaz7r8xfii8jsf2b0x3bpb3bj-qtbase-5.10.1/lib/libQt5Widgets.so.5
#5  0x0000000000434b47 in QTerminalApp::newWindow(bool, TerminalConfig&) [clone .constprop.21] ()
#6  0x000000000041612b in main ()
(gdb) 
```
