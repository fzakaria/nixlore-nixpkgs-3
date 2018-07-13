From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mendeley 1.19.1 crash
Date: Fri, 13 Jul 2018 06:17:00 +0000
Message-ID: <43461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43461
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
for the past month, I haven't been able to open a pdf from mendey (installed through home-manager). I dunno if it's a mismatch between the system state and home-manager state (I've tried to rebuild both at the same time to no avail). I wonder if anyone has the same issue ?
```
QFSFileEngine::open: No file name specified
[0713/143902.966445:WARNING:stack_trace_posix.cc(699)] Failed to open file: /run/nscd/dbRYbR55 (deleted)
  Error: No such file or directory
[3468:3468:0713/143903.111115:ERROR:gpu_process_transport_factory.cc(1019)] Lost UI shared context.
Received signal 11 SEGV_MAPERR 000005452b34
#0 0x7f596579719e <unknown>
#1 0x7f596411e07c <unknown>
#2 0x7f5965797687 <unknown>
#3 0x7f596b50df10 <unknown>
#4 0x7f5962d9a85e <unknown>
#5 0x7f5962d9a988 <unknown>
#6 0x7f5962d27577 QWidgetPrivate::inheritStyle()
#7 0x7f5962d273d7 QWidgetPrivate::setStyle_helper()
#8 0x7f5962d27651 QWidgetPrivate::inheritStyle()
#9 0x7f5962d273d7 QWidgetPrivate::setStyle_helper()
#10 0x7f5962d27651 QWidgetPrivate::inheritStyle()
#11 0x7f5962d273d7 QWidgetPrivate::setStyle_helper()
#12 0x7f5962d27651 QWidgetPrivate::inheritStyle()
#13 0x7f5962d273d7 QWidgetPrivate::setStyle_helper()
#14 0x7f5962d27651 QWidgetPrivate::inheritStyle()
#15 0x7f5962d273d7 QWidgetPrivate::setStyle_helper()
#16 0x7f5962d27651 QWidgetPrivate::inheritStyle()
#17 0x7f5962d37e8e QWidget::setParent()
#18 0x7f5962e97c50 <unknown>
#19 0x00000086b547 PdfViewerTab::stealDetailsPane()
#20 0x000000848edc MainWindowTabViewController::handleTabChange()
#21 0x00000075e84b <unknown>
#22 0x7f5961f8a84b QMetaObject::activate()
#23 0x7f5962e9abee QTabBar::currentChanged()
#24 0x7f5962e9f1bd QTabBar::setCurrentIndex()
#25 0x00000082a8d9 MainWindow::openViewerTab()
#26 0x00000075fb0c <unknown>
#27 0x7f5961f8a84b QMetaObject::activate()
#28 0x000000b4834a DocumentFileFetcher::fileForInternalViewer()
#29 0x000000a80204 DocumentFileFetcher::openLocalFile()
#30 0x000000a80c8c DocumentFileFetcher::open()
#31 0x00000081e25b MainWindow::openDocumentFile()
#32 0x00000081e308 MainWindow::openDocumentFile()
#33 0x00000075fbb8 <unknown>
#34 0x7f5961f8b372 QObject::event()
#35 0x7f5962d37223 QWidget::event()
#36 0x7f5962e3e2e0 QMainWindow::event()
#37 0x7f5962cf802c QApplicationPrivate::notify_helper()
#38 0x7f5962cff5df QApplication::notify()
#39 0x7f5961f5b608 QCoreApplication::notifyInternal2()
#40 0x7f5961f5e14d QCoreApplicationPrivate::sendPostedEvents()
#41 0x7f5961fb6113 <unknown>
#42 0x7f595ead3f47 g_main_context_dispatch
#43 0x7f595ead4180 g_main_context_iterate.isra.26
#44 0x7f595ead420c g_main_context_iteration
#45 0x7f5961fb573f QEventDispatcherGlib::processEvents()
#46 0x7f594d040461 <unknown>
#47 0x7f5961f5993a QEventLoop::exec()
#48 0x7f5961f62e00 QCoreApplication::exec()
#49 0x00000073d913 main
#50 0x7f5961005b8e __libc_start_main
#51 0x000000740379 _start
  r8: 0000000000000000  r9: ffffffffffffffff r10: 0000000000000000 r11: 0000000000000000
 r12: 0000000004db7ec0 r13: 0000000003647238 r14: 0000000000000208 r15: 0000000000000001
  di: 0000000000000000  si: 0000000000000000  bp: 00007fff9b2e9400  bx: 00000000036471b8
  dx: 0000000000000000  ax: 0000000005452b14  cx: 0000000000000000  sp: 00007fff9b2e9400
  ip: 00007f5962d9a85e efl: 0000000000010206 cgf: 002b000000000033 erf: 0000000000000004
 trp: 000000000000000e msk: 0000000000000000 cr2: 0000000005452b34
[end of stack trace]
Calling _exit(1). Core file will not be generated.

```
### Steps to reproduce
Open mendeley and open a pdf.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.24, NixOS, 18.09.git.613a7ee (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - nixpkgs: `/home/teto/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43461
