From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix shell in ammonite package #68151
Date: Fri, 22 Nov 2019 17:24:05 +0000
Message-ID: <73905.c557619687@nixpkgs.nixlore.dev>
In-Reply-To: <73905@nixpkgs.nixlore.dev>
References: <73905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73905#issuecomment-557619687
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you considered using `#!/usr/bin/env bash` because `#!/bin/sh` is not always `bash`. Otherwise  LGTM

Good question. Upstream recommends `/usr/bin/env sh` (oddly enough) as a shebang. The shell script[1] looks like it's meant to not only work with any POSIX sh but also with batch.exe. It's very short because the rest of the file is in fact the JAR and I don't see any bashisms. To test this hypothesis further, I passed it to [dash](https://github.com/NixOS/nixpkgs/blob/master/pkgs/shells/dash/default.nix) and surely enough, ammonite started as usual. Thus I think /bin/sh is appropriate.

[1]
```sh
@ 2>/dev/null # 2>nul & echo off & goto BOF
:
exec /nix/store/qdb4a4qww23a6cb408qi5r7ypmk1c6dp-openjdk-8u222-ga-jre/bin/java -Xmx500m -XX:+UseG1GC $JAVA_OPTS -cp "$0" ammonite.Main --no-remote-logging "$@"
exit

:BOF
@echo off
java -Xmx500m -XX:+UseG1GC %JAVA_OPTS% -cp "%~dpnx0" ammonite.Main %*
exit /B %errorlevel%
PK
... rest of the jar
