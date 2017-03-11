From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dashpay: 0.12.055 -> 0.12.1.3
Date: Sat, 11 Mar 2017 17:23:14 +0000
Message-ID: <23761.c285882284@nixpkgs.nixlore.dev>
In-Reply-To: <23761@nixpkgs.nixlore.dev>
References: <23761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23761#issuecomment-285882284
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me the build fails with:
```
[...]
  CXX      qt/qt_libbitcoinqt_a-coincontroldialog.o
  CXX      qt/qt_libbitcoinqt_a-coincontroltreewidget.o
  CXX      qt/qt_libbitcoinqt_a-darksendconfig.o
  CXX      qt/qt_libbitcoinqt_a-editaddressdialog.o
  CXX      qt/qt_libbitcoinqt_a-masternodelist.o
  CXX      qt/qt_libbitcoinqt_a-openuridialog.o
  CXX      qt/qt_libbitcoinqt_a-overviewpage.o
  CXX      qt/qt_libbitcoinqt_a-paymentrequestplus.o
  CXX      qt/qt_libbitcoinqt_a-paymentserver.o
  CXX      qt/qt_libbitcoinqt_a-receivecoinsdialog.o
  CXX      qt/qt_libbitcoinqt_a-receiverequestdialog.o
qt/masternodelist.cpp: In member function 'void MasternodeList::updateMyMasternodeInfo(QString, QString, masternode_info_t&)':
qt/masternodelist.cpp:193:172: error: 'class QDateTime' has no member named 'offsetFromUtc'
                                                                                                    infoMn.fInfoValid ? infoMn.nTimeLastPing + QD
ateTime::currentDateTime().offsetFromUtc() : 0)));
                                                                                                                                                 
                           ^
qt/masternodelist.cpp: In member function 'void MasternodeList::updateNodeList()':
qt/masternodelist.cpp:276:173: error: 'class QDateTime' has no member named 'offsetFromUtc'
         QTableWidgetItem *lastSeenItem = new QTableWidgetItem(QString::fromStdString(DateTimeStrFormat("%Y-%m-%d %H:%M", mn.lastPing.sigTime + QDateTime::currentDateTime().offsetFromUtc())));
                                                                                                                                                                             ^
At global scope:
cc1plus: warning: unrecognized command line option '-Wno-self-assign'
make[2]: *** [Makefile:6836: qt/qt_libbitcoinqt_a-masternodelist.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: Leaving directory '/tmp/nix-build-dashpay-0.12.1.3.drv-0/dash-v0.12.1.3-src/src'
make[1]: *** [Makefile:9027: all-recursive] Error 1
make[1]: Leaving directory '/tmp/nix-build-dashpay-0.12.1.3.drv-0/dash-v0.12.1.3-src/src'
make: *** [Makefile:651: all-recursive] Error 1
builder for ‘/nix/store/zy6phsayp6f3qsnrzx9sqk9ihyng4j3a-dashpay-0.12.1.3.drv’ failed with exit code 2
```

I added `enableParallelBuilding = true;` to decrease the wait, but the failure doesn't seem like a parallel-make problem.
