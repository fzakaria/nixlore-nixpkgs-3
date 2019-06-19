From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpgme: 1.13.0 -> 1.13.1
Date: Wed, 19 Jun 2019 10:27:14 +0000
Message-ID: <63260.c503502941@nixpkgs.nixlore.dev>
In-Reply-To: <63260@nixpkgs.nixlore.dev>
References: <63260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63260#issuecomment-503502941
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg: Is there a way to "disable" `kpmcore` for `libsForQt511` and the other older Qt versions? `libsForQt512.kpmcore` builds fine. Also: It seems like the most recent version is 4.0.0: https://github.com/KDE/kpmcore/releases

The build for `libsForQt511.kpmcore` fails with:
```
/nix/store/zizh5qzhcn4wzm06z99297ckalwrrpfk-binutils-2.31.1/bin/ld: /nix/store/vqhkp85mwx0rdkxg259f2yp1cq0z2x8d-ki18n-5.58.0/lib/libKF5I18n.so.5.58.0: undefined reference to `qt_version_tag@Qt_5.12'
/nix/store/zizh5qzhcn4wzm06z99297ckalwrrpfk-binutils-2.31.1/bin/ld: /nix/store/hh33gsj4fywv3sxmnjldhjnrxhbdxfri-kwidgetsaddons-5.58.0/lib/libKF5WidgetsAddons.so.5.58.0: undefined reference to `QCoreApplication::sendEvent(QObject*, QEvent*)@Qt_5'
collect2: error: ld returned 1 exit status
```
