From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjfx*: enable strictDeps and structuredAttrs for all versions
Date: Tue, 15 Dec 2026 12:37:40 +0000
Message-ID: <597569.c7735167782@nixpkgs.nixlore.dev>
In-Reply-To: <597569@nixpkgs.nixlore.dev>
References: <597569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597569#issuecomment-7735167782
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215123740.6gpjQgxKZDg61XsHRM3xcP5OScFlQpMPgkzG0RTD5hQ@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 597569`
Commit: `294863a2cc8b2acae70eb74066efeacbc2448ee0`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- moneydance

  ✅ 23 packages built:

- ganttproject-bin
- openjfx17 (javaPackages.openjfx17)
- autopsy
- greenfoot
- bluej
- davmail
- mcaselector
- maptool
- minion
- olvid
- openjfx (openjfx21, javaPackages.openjfx21)
- keyboard-layout-editor
- pattypan
- quark-goldleaf
- scenebuilder
- scenic-view
- soapui
- sportstracker
- vatprism
- openjfx25 (javaPackages.openjfx25)
- pdfsam-basic
- hmcl
- jabref
```
error: Cannot build '/nix/store/997mvhpny162f3z6nl3hiry8p323pgb0-openjdk-25.0.5.1+2.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/k5bnni32q6kg68dcpwgdkiqmyny1k9am-openjdk-25.0.5.1+2
         /nix/store/y8f6a8b6k8nxz9414l8p93gqbw75fb6w-openjdk-25.0.5.1+2-debug
       Last 25 log lines:
       > Error occurred during initialization of boot layer
       > java.lang.ExceptionInInitializerError
       > Caused by: java.lang.IllegalArgumentException: duplicate element: jdk.jsobject
       > make[3]: *** [modules/jdk.compiler/Gendata.gmk:60: /build/source/build/linux-x86_64-server-release/buildtools/create_symbols_javac/_the.COMPILE_CREATE_SYMBOLS_batch] Error 1
       > make[2]: *** [make/Main.gmk:136: jdk.compiler-gendata] Error 2
       > make[2]: *** Waiting for unfinished jobs....
       >
       > ERROR: Build failed for target 'images' in configuration 'linux-x86_64-server-release' (exit code 2)
       > Stopping javac server
       >
       > === Output from failing command(s) repeated here ===
       > * For target buildtools_create_symbols_javac__the.COMPILE_CREATE_SYMBOLS_batch:
       > Error occurred during initialization of boot layer
       > java.lang.ExceptionInInitializerError
       > Caused by: java.lang.IllegalArgumentException: duplicate element: jdk.jsobject
       >
       > * All command lines available in /build/source/build/linux-x86_64-server-release/make-support/failure-logs.
       > === End of repeated output ===
       >
       > No indication of failed target found.
       > HELP: Try searching the build log for '] Error'.
       > HELP: Run 'make doctor' to diagnose build problems.
       >
       > make[1]: *** [/build/source/make/Init.gmk:151: main] Error 2
       > make: *** [/build/source/make/PreInit.gmk:165: images] Error 2
```
