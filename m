From: "badmutex" <badmutex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cvs login on HighSierra gives Illegal instruction: 4
Date: Tue, 20 Mar 2018 05:26:47 +0000
Message-ID: <36532.c374480427@nixpkgs.nixlore.dev>
In-Reply-To: <36532@nixpkgs.nixlore.dev>
References: <36532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36532#issuecomment-374480427
X-GitHub-Login: badmutex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think its the same issue, where the report is somehow context sensitive.

The problem binary for the `qt5.qtwebkit` build turns out to be bison, namely from the `bison2` attribute. Using `bison3` works fine.

From the build log:
```
bison --no-lines --skeleton=yacc.c --defines=generated/ExpressionParser_tab.h --output=generated/ExpressionParser_tab.cpp src/compiler/preprocessor/ExpressionParser.y
make[2]: *** [Makefile.ANGLE.DerivedSources:428: generated/ExpressionParser_tab.h] Illegal instruction: 4
```

Invoked manually:
```
➜  ANGLE ~/nixpkgs/result/bin/bison src/compiler/preprocessor/ExpressionParser.y
[1]    44154 illegal hardware instruction  ~/nixpkgs/result/bin/bison src/compiler/preprocessor/ExpressionParser.y
```

(where `44154` is the PID)
