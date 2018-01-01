From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phantomjs2: Fixes build with Qt5.10
Date: Mon, 01 Jan 2018 20:30:49 +0000
Message-ID: <33290.r86068849@nixpkgs.nixlore.dev>
In-Reply-To: <33290@nixpkgs.nixlore.dev>
References: <33290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33290#pullrequestreview-86068849
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
flex --noline --nounistd --outfile=generated/Tokenizer_lex.cpp src/compiler/preprocessor/Tokenizer.l
bison --no-lines --skeleton=yacc.c --defines=generated/glslang_tab.h --output=generated/glslang_tab.cpp src/compiler/glslang.y
make[2]: *** [Makefile.ANGLE.DerivedSources:417: generated/glslang_tab.h] Illegal instruction: 4
make[2]: Leaving directory '/private/tmp/nix-build-qtwebkit-5.9.1.drv-0/qtwebkit-opensource-src-5.9.1/Source/ThirdParty/ANGLE'
make[1]: *** [Makefile.ANGLE:42: sub-DerivedSources-pri-make_first-ordered] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-qtwebkit-5.9.1.drv-0/qtwebkit-opensource-src-5.9.1/Source/ThirdParty/ANGLE'
make: *** [Makefile:139: sub-Source-ThirdParty-ANGLE-ANGLE-pro-make_first-ordered] Error 2
builder for ‘/nix/store/i7vvxx276ia8mf5iibkhznh660rr8f07-qtwebkit-5.9.1.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/9k3zj6388p7qs4m37hdgdbjlx7hlr9a2-phantomjs-2.1.1.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/9k3zj6388p7qs4m37hdgdbjlx7hlr9a2-phantomjs-2.1.1.drv’ failed
```
