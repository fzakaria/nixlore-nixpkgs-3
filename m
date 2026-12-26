From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sqlite: 3.54.1 -> 3.55.0, improve version handling
Date: Sat, 26 Dec 2026 13:27:40 +0000
Message-ID: <603045.c8094166459@nixpkgs.nixlore.dev>
In-Reply-To: <603045@nixpkgs.nixlore.dev>
References: <603045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603045#issuecomment-8094166459
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 603045 --package pkgsMusl.sqlite`
Commit: `ff8aac2cb05617059ff8abfa68028ce6ab884d00`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- pkgsMusl.sqlite

---

pkgsMusl.sqlite
<pre>04:32 bld(8/8) fuzz(18/18) tcl(2605/2670) f1 r20 ETC 00:24
04:34 bld(8/8) fuzz(18/18) tcl(2622/2670) f1 r20 ETC 00:22
04:36 bld(8/8) fuzz(18/18) tcl(2644/2670) f1 r20 ETC 00:19
04:38 bld(8/8) fuzz(18/18) tcl(2656/2670) f1 r14 ETC 00:17
04:40 bld(8/8) fuzz(18/18) tcl(2659/2670) f1 r11 ETC 00:16
04:42 bld(8/8) fuzz(18/18) tcl(2663/2670) f1 r7 ETC 00:13
04:44 bld(8/8) fuzz(18/18) tcl(2664/2670) f1 r6 ETC 00:09
04:46 bld(8/8) fuzz(18/18) tcl(2665/2670) f1 r5 ETC 00:07
04:48 bld(8/8) fuzz(18/18) tcl(2667/2670) f1 r3 ETC 00:05
04:50 bld(8/8) fuzz(18/18) tcl(2668/2670) f1 r2 ETC 00:03
04:52 bld(8/8) fuzz(18/18) tcl(2669/2670) f1 r1 ETC 00:00
04:52 bld(8/8) fuzz(18/18) tcl(2670/2670) f1 ETC 00:00

1 failures:
FAILED: All-O0 test/lock4.test
Test database is /build/sqlite-src-3550000/testrunner.db
Test log is /build/sqlite-src-3550000/testrunner.log
1 errors out of 936848 tests in 04:52 on  Linux 64-bit
SQLite 2026-12-07 14:18:39 c63252be05c68d554991a6c822b67595ea358916c16f2c27d1c6
make: *** [/build/sqlite-src-3550000/main.mk:1912: devtest] Error 1</pre>

---

Came here hoping this update would fix `sqlite` on musl, which currently fails in the checkPhase. The update seems to fail as well, although it looks like a different test.
