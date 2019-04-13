From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_Deadbeef_0.7.2_=E2=86=92_1.8.0?=
Date: Sat, 13 Apr 2019 13:13:11 +0000
Message-ID: <59187.c482808081@nixpkgs.nixlore.dev>
In-Reply-To: <59187@nixpkgs.nixlore.dev>
References: <59187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59187#issuecomment-482808081
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replacing our wildmidi.so with wildmidi.so from [upstream](https://sourceforge.net/projects/deadbeef/files/travis/linux/1.8.0/deadbeef-static_1.8.0-1_x86_64.tar.bz2/download) fixed it.

So did the one built using the following command in `nix-shell -A deadbeef`:
```shell
unpackPhase
cd source
cd plugins/wildmidi
gcc -shared -Iinclude -DWILDMIDI_VERSION=\"0.2.2\" -DWILDMIDILIB_VERSION=\"0.2.2\" -DTIMIDITY_CFG=\"/etc/timidity.conf\" -fPIC wildmidiplug.c src/wildmidi_lib.c include/wildmidi_lib.h -o wildmidi.so -lm
```
If we build deadbeef with debugging info using `nix-build -E 'with import <nixpkgs> {}; enableDebugging deadbeef'` where the symbol comes from:
```ShellSession
$ nm -A -D -l result/lib/deadbeef/wildmidi.so
result/lib/deadbeef/wildmidi.so:0000000000018080 B X	/build/source/plugins/wildmidi/src/wildmidi_lib.c:399
```
Apparently, it is from this global variable:

https://github.com/DeaDBeeF-Player/deadbeef/blob/7ac83fb204fc3c8a35486ef8f9550cd98cec674e/plugins/wildmidi/src/wildmidi_lib.c#L399

But its name is `b`, not `X`.

I tried `hardeningDisable = ["all"];` but that did not help. What else could be renaming the symbol?
