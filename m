From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox and VLC segfaults related to QT_PLUGIN_PATH
Date: Wed, 09 Sep 2015 13:17:05 +0000
Message-ID: <9732.c138906207@nixpkgs.nixlore.dev>
In-Reply-To: <9732@nixpkgs.nixlore.dev>
References: <9732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9732#issuecomment-138906207
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a stack trace:

```
#0  0x00007f340c8697d0 in ?? ()
#1  0x00007f34239813c0 in QFactoryLoader::updateDir(QString const&, QSettings&) () from /nix/store/flc5nsissjnsbx07kxf35k5642l7c8b6-qt-4.8.7/lib/libQtCore.so.4
#2  0x00007f3423982107 in QFactoryLoader::update() () from /nix/store/flc5nsissjnsbx07kxf35k5642l7c8b6-qt-4.8.7/lib/libQtCore.so.4
#3  0x00007f342398231f in QFactoryLoader::QFactoryLoader(char const*, QString const&, Qt::CaseSensitivity) () from /nix/store/flc5nsissjnsbx07kxf35k5642l7c8b6-qt-4.8.7/lib/libQtCore.so.4
#4  0x00007f3422dd456c in QIcon::addFile(QString const&, QSize const&, QIcon::Mode, QIcon::State) () from /nix/store/flc5nsissjnsbx07kxf35k5642l7c8b6-qt-4.8.7/lib/libQtGui.so.4
#5  0x00007f3422dd468a in QIcon::QIcon(QString const&) () from /nix/store/flc5nsissjnsbx07kxf35k5642l7c8b6-qt-4.8.7/lib/libQtGui.so.4
#6  0x00007f3424fe7d5f in UIMachineWindow::UIMachineWindow(UIMachineLogic*, unsigned long) () from /nix/store/ihm2fzmi0z7xl4rw2lgpwdpzl6ksqvpf-virtualbox-5.0.0-3.18.20/libexec/virtualbox/VirtualBox.so
#7  0x00007f3425001239 in UIMachineWindowNormal::UIMachineWindowNormal(UIMachineLogic*, unsigned long) ()
   from /nix/store/ihm2fzmi0z7xl4rw2lgpwdpzl6ksqvpf-virtualbox-5.0.0-3.18.20/libexec/virtualbox/VirtualBox.so
#8  0x00007f3424fe89e8 in UIMachineWindow::create(UIMachineLogic*, unsigned long) () from /nix/store/ihm2fzmi0z7xl4rw2lgpwdpzl6ksqvpf-virtualbox-5.0.0-3.18.20/libexec/virtualbox/VirtualBox.so
#9  0x00007f3425000967 in UIMachineLogicNormal::prepareMachineWindows() () from /nix/store/ihm2fzmi0z7xl4rw2lgpwdpzl6ksqvpf-virtualbox-5.0.0-3.18.20/libexec/virtualbox/VirtualBox.so
#10 0x00007f3424fd8de6 in UIMachineLogic::prepare() () from /nix/store/ihm2fzmi0z7xl4rw2lgpwdpzl6ksqvpf-virtualbox-5.0.0-3.18.20/libexec/virtualbox/VirtualBox.so
#11 0x00007f3424fd7eb9 in UIMachine::sltChangeVisualState(UIVisualStateType) () from /nix/store/ihm2fzmi0z7xl4rw2lgpwdpzl6ksqvpf-virtualbox-5.0.0-3.18.20/libexec/virtualbox/VirtualBox.so
#12 0x00007f3424fd80d1 in UIMachine::prepareMachineLogic() () from /nix/store/ihm2fzmi0z7xl4rw2lgpwdpzl6ksqvpf-virtualbox-5.0.0-3.18.20/libexec/virtualbox/VirtualBox.so
#13 0x00007f3424fd8142 in UIMachine::prepare() () from /nix/store/ihm2fzmi0z7xl4rw2lgpwdpzl6ksqvpf-virtualbox-5.0.0-3.18.20/libexec/virtualbox/VirtualBox.so
#14 0x00007f3424fd82d8 in UIMachine::create() () from /nix/store/ihm2fzmi0z7xl4rw2lgpwdpzl6ksqvpf-virtualbox-5.0.0-3.18.20/libexec/virtualbox/VirtualBox.so
#15 0x00007f3424fd85fd in UIMachine::startMachine(QString const&) () from /nix/store/ihm2fzmi0z7xl4rw2lgpwdpzl6ksqvpf-virtualbox-5.0.0-3.18.20/libexec/virtualbox/VirtualBox.so
#16 0x00007f3424f1561a in TrustedMain () from /nix/store/ihm2fzmi0z7xl4rw2lgpwdpzl6ksqvpf-virtualbox-5.0.0-3.18.20/libexec/virtualbox/VirtualBox.so
#17 0x00007f342e79a995 in __libc_start_main () from /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/libc.so.6
#18 0x0000000000401589 in _start ()
```
