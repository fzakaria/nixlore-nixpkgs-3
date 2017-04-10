From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpsbabel: fix darwin build
Date: Mon, 10 Apr 2017 20:52:17 +0000
Message-ID: <23572.c293075289@nixpkgs.nixlore.dev>
In-Reply-To: <23572@nixpkgs.nixlore.dev>
References: <23572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23572#issuecomment-293075289
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin stdenv now uses `llvm-4` which is a little bit more strict about pointer comparison.

```
clang++  -g -O2 -Wall -c   -I. -F/nix/store/szvcwp7q53aw0mzhvc60v4v6kcyzhpl7-qt-4.8.7/lib  -DHAVE_CONFIG_H -DNEW_STRINGS wintec_tes.cc -o wintec_tes.o
clang++  -g -O2 -Wall -c   -I. -F/nix/store/szvcwp7q53aw0mzhvc60v4v6kcyzhpl7-qt-4.8.7/lib  -DHAVE_CONFIG_H -DNEW_STRINGS subrip.cc -o subrip.o
bushnell.cc:138:36: error: ordered comparison between pointer and zero ('const char *' and 'int')
  for (t = bushnell_icons; t->icon > 0; t++) {
                           ~~~~~~~ ^ ~
bushnell.cc:150:36: error: ordered comparison between pointer and zero ('const char *' and 'int')
  for (t = bushnell_icons; t->icon > 0; t++) {
                           ~~~~~~~ ^ ~
2 errors generated.
make: *** [Makefile:128: bushnell.o] Error 1
make: *** Waiting for unfinished jobs....
builder for ‘/nix/store/kwh7xxq16h20f088pvdc9zsjkhqbsmsd-gpsbabel-1.5.3.drv’ failed with exit code 2
```
