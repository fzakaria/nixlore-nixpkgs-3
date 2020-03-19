From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuplot_qt: fix on darwin
Date: Thu, 19 Mar 2020 19:15:23 +0000
Message-ID: <82815.r378020216@nixpkgs.nixlore.dev>
In-Reply-To: <82815@nixpkgs.nixlore.dev>
References: <82815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82815#pullrequestreview-378020216
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what's exactly causing the issue, but a sandboxed build segfaults.

EDIT: it's probably icudt62l.dat

```
/nix/store/87537gagq5qz84zrllgl25c3gmgc5vw7-qtbase-5.12.7-dev/bin/moc -o qtterminal/moc_QtGnuplotEvent.cpp qtterminal/QtGnuplotEvent.h
/nix/store/87537gagq5qz84zrllgl25c3gmgc5vw7-qtbase-5.12.7-dev/bin/rcc -name QtGnuplotResource -o qtterminal/qrc_QtGnuplotResource.cpp qtterminal/QtGnuplotResource.qrc
lrelease qtterminal/po/qtgnuplot_fr.ts -qm qtgnuplot_fr.qm
make[4]: *** [Makefile:1271: qtgnuplot_fr.qm] Segmentation fault: 11
```

```
kernel: (Sandbox) Sandbox: lrelease(93102) deny(1) file-read-data /Library/Preferences/.GlobalPreferences.plist
kernel: (Sandbox) Sandbox: lrelease(93102) deny(1) file-read-data /private/etc/passwd
kernel: (Sandbox) Sandbox: lrelease(93102) deny(1) file-read-metadata /private/etc/passwd
kernel: (Sandbox) Sandbox: lrelease(93102) deny(1) file-read-metadata /private/var/db/timezone/zoneinfo
kernel: (Sandbox) Sandbox: lrelease(93102) deny(1) file-read-metadata /usr/share/icu/icudt62l.dat
```
