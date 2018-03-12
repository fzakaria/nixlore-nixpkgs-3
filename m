From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teamspeak_client is broken in master
Date: Mon, 12 Mar 2018 17:42:40 +0000
Message-ID: <36793.c372399164@nixpkgs.nixlore.dev>
In-Reply-To: <36793@nixpkgs.nixlore.dev>
References: <36793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36793#issuecomment-372399164
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally downloaded the dang thing (wow that was slow haha), I can reproduce the crash and don't think I have any mixed Qt versions since everything else seems fine :).

Here's a stacktrace, FWIW:

```
QCoreApplication::applicationDirPath: Please instantiate the QApplication object first
[New Thread 0x7fffd6fb9700 (LWP 22902)]
[New Thread 0x7fffd4dae700 (LWP 22903)]
[New Thread 0x7fffcef3a700 (LWP 22904)]

Thread 1 ".ts3client-wrap" received signal SIGSEGV, Segmentation fault.
0x00007ffff69f5c40 in QVariant::QVariant(QVariant const&) ()
   from /nix/store/01hk16xsvma9mvjyfz522y0yynkfn8fq-qtbase-5.10.1/lib/libQt5Core.so.5
(gdb) bt
#0  0x00007ffff69f5c40 in QVariant::QVariant(QVariant const&) ()
   from /nix/store/01hk16xsvma9mvjyfz522y0yynkfn8fq-qtbase-5.10.1/lib/libQt5Core.so.5
#1  0x00007fffce2f031b in ?? ()
   from /nix/store/k6897vfysipbjnfglnzbl7lxwszy3g25-qtbase-5.10.1-bin/lib/qt-5.10/plugins/sqldrivers/libqsqlite.so
#2  0x00007fffce2edbce in ?? ()
   from /nix/store/k6897vfysipbjnfglnzbl7lxwszy3g25-qtbase-5.10.1-bin/lib/qt-5.10/plugins/sqldrivers/libqsqlite.so
#3  0x00007ffff5265e94 in QSqlQuery::exec() ()
   from /nix/store/01hk16xsvma9mvjyfz522y0yynkfn8fq-qtbase-5.10.1/lib/libQt5Sql.so.5
#4  0x0000000000af5da2 in ?? ()
#5  0x0000000000af26ec in ?? ()
#6  0x0000000000c11caf in ?? ()
#7  0x0000000000c154b4 in ?? ()
#8  0x0000000000c0702c in ?? ()
#9  0x0000000000bd69fa in ?? ()
#10 0x00007fffed69c020 in __libc_start_main ()
   from /nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/libc.so.6
#11 0x00000000004cf751 in ?? ()
#12 0x00007fffffffcff8 in ?? ()
#13 0x000000000000001c in ?? ()
#14 0x0000000000000001 in ?? ()
#15 0x00007fffffffd39a in ?? ()
#16 0x0000000000000000 in ?? ()

```
