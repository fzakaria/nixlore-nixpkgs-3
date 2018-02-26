From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Android Cross compilation
Date: Mon, 26 Feb 2018 18:06:32 +0000
Message-ID: <35451.c368593368@nixpkgs.nixlore.dev>
In-Reply-To: <35451@nixpkgs.nixlore.dev>
References: <35451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35451#issuecomment-368593368
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, does this work for you?

Trying to build coreutils:

```
$ nix build -f pkgs/top-level/release-cross.nix android64.coreutils
builder for '/nix/store/sgf8y6flk0md2yjrl701hhkp7labjszk-attr-2.4.47-aarch64-unknown-linux-android.drv' failed with exit code 77; last 10 log lines:
  fixing libtool script ./ltmain.sh
  configure flags: --disable-static --prefix=/nix/store/kfnhn1197c1qbha8fswl0dbk6nywpaa1-attr-2.4.47-aarch64-unknown-linux-android --bindir=/nix/store/4n7nkr8nrlv31n5d2jixsn6g2b00w47c-attr-2.4.47-aarch64-unknown-linux-android-bin/bin --sbindir=/nix/store/4n7nkr8nrlv31n5d2jixsn6g2b00w47c-attr-2.4.47-aarch64-unknown-linux-android-bin/sbin --includedir=/nix/store/88jqmlbagsiv3rmnjij85ac6yrkhg2kh-attr-2.4.47-aarch64-unknown-linux-android-dev/include --oldincludedir=/nix/store/88jqmlbagsiv3rmnjij85ac6yrkhg2kh-attr-2.4.47-aarch64-unknown-linux-android-dev/include --mandir=/nix/store/01mv8bnl4dw6yjlpjakpk4izzj71xs0b-attr-2.4.47-aarch64-unknown-linux-android-man/share/man --infodir=/nix/store/4n7nkr8nrlv31n5d2jixsn6g2b00w47c-attr-2.4.47-aarch64-unknown-linux-android-bin/share/info --docdir=/nix/store/bkpzzf59ihzapycyshqj8czyk02v9lk4-attr-2.4.47-aarch64-unknown-linux-android-doc/share/doc/ --libdir=/nix/store/kfnhn1197c1qbha8fswl0dbk6nywpaa1-attr-2.4.47-aarch64-unknown-linux-android/lib --libexecdir=/nix/store/kfnhn1197c1qbha8fswl0dbk6nywpaa1-attr-2.4.47-aarch64-unknown-linux-android/libexec --localedir=/nix/store/kfnhn1197c1qbha8fswl0dbk6nywpaa1-attr-2.4.47-aarch64-unknown-linux-android/share/locale MAKE=make MSGFMT=msgfmt MSGMERGE=msgmerge XGETTEXT=xgettext ECHO=echo SED=sed AWK=gawk --build=x86_64-unknown-linux-gnu --host=aarch64-unknown-linux-android
  checking build system type... x86_64-unknown-linux-gnu
  checking host system type... aarch64-unknown-linux-android
  checking how to print strings... printf
  checking for aarch64-unknown-linux-android-gcc... aarch64-unknown-linux-android-gcc
  checking whether the C compiler works... no
  configure: error: in `/build/attr-2.4.47':
  configure: error: C compiler cannot create executables
  See `config.log' for more details
cannot build derivation '/nix/store/pfr8dwlb6n7cxpm19xvn7ajsrl8vnw3d-coreutils-8.29-aarch64-unknown-linux-android.drv': 1 dependencies couldn't be built
```

Similar for ncurses, and such.
