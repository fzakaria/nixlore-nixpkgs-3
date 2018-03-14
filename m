From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emscripten{,fastcomp}: -> 1.37.36
Date: Wed, 14 Mar 2018 21:13:59 +0000
Message-ID: <37022.c373176864@nixpkgs.nixlore.dev>
In-Reply-To: <37022@nixpkgs.nixlore.dev>
References: <37022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37022#issuecomment-373176864
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error:
```
--------------------
./configure --prefix=/nix/store/gjdd23kqvbhsy0dbgqzp1xcpgdckxpv7-emscripten-zlib-1.2.11
Wed Mar 14 16:13:03 CDT 2018
=== ztest1647.c ===
extern int getchar();
int hello() {return getchar();}
===
python /nix/store/97nzz1a2a1z234g3cajs62l5nsh4rmwy-emscripten-1.37.36/share/emscripten/emcc.py -c ztest1647.c
... using python /nix/store/97nzz1a2a1z234g3cajs62l5nsh4rmwy-emscripten-1.37.36/share/emscripten/emcc.py

Checking for obsessive-compulsive compiler options...
=== ztest1647.c ===
int foo() { return 0; }
===
python /nix/store/97nzz1a2a1z234g3cajs62l5nsh4rmwy-emscripten-1.37.36/share/emscripten/emcc.py -c ztest1647.c
./configure: line 370: python: command not found
(exit code 127)
Compiler error reporting is too harsh for ./configure (perhaps remove -Werror).
** ./configure aborting.
--------------------
```
