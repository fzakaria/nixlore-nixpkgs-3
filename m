From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuplot_qt: fix on darwin
Date: Tue, 24 Mar 2020 05:24:23 +0000
Message-ID: <82815.c603023249@nixpkgs.nixlore.dev>
In-Reply-To: <82815@nixpkgs.nixlore.dev>
References: <82815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82815#issuecomment-603023249
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> EDIT: it's probably icudt62l.dat

Yes, I can confirm that adding /usr/share/icu/icudt62l.dat to `extra-sandbox-paths` fixes the build.

Unfortunately, I don't think we can do much about this on our side:
```
Thread 0 Crashed:: Dispatch queue: com.apple.main-thread
0   com.apple.CoreFoundation      	0x00007fff5356ddc0 CFNumberFormatterCreateStringWithValue + 107
1   libQt5Core.5.dylib            	0x000000010d4ab23d QSystemLocale::query(QSystemLocale::QueryType, QVariant) const + 1213
2   libQt5Core.5.dylib            	0x000000010d45d79c QLocalePrivate::updateSystemPrivate() + 1004
3   libQt5Core.5.dylib            	0x000000010d462bb4 QLocale::system() + 116
4   lrelease                      	0x000000010d313681 0x10d312000 + 5761
5   libdyld.dylib                 	0x00007fff7f4583d5 start + 1
```
