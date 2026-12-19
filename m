From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/stdenv: document makeStaticBinaries and pkgsStatic
Date: Sat, 19 Dec 2026 07:12:49 +0000
Message-ID: <604550.patch.22fa7cb25cdc@nixpkgs.nixlore.dev>
In-Reply-To: <604550@nixpkgs.nixlore.dev>
References: <604550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604550/commits/22fa7cb25cdc7afefdf2dda943adb40bf5daeefa
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
Assisted-by: Cursor (Claude Fable 5.2)
---
 doc/redirects.json                      |  3 ++
 doc/stdenv/cross-compilation.chapter.md | 41 +++++++++++++++++++------
 2 files changed, 34 insertions(+), 10 deletions(-)

diff --git a/doc/redirects.json b/doc/redirects.json
index 65a3ab07ac93..1cbe21cf72a7 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -2017,6 +2017,9 @@
   "cross-static-on-non-static-platform": [
     "index.html#cross-static-on-non-static-platform"
   ],
+  "cross-qa-static-executables": [
+    "index.html#cross-qa-static-executables"
+  ],
   "sec-cross-usage": [
     "index.html#sec-cross-usage"
   ],
diff --git a/doc/stdenv/cross-compilation.chapter.md b/doc/stdenv/cross-compilation.chapter.md
index 8989fb9f9c02..32dcdad38c22 100644
--- a/doc/stdenv/cross-compilation.chapter.md
+++ b/doc/stdenv/cross-compilation.chapter.md
@@ -230,12 +230,27 @@ Example of an error which this fixes.
 
 `[Errno 8] Exec format error: './gdk3-scan'`
 
-#### Using `-static` outside a `isStatic` platform. {#cross-static-on-non-static-platform}
+#### How do I link a single executable statically? {#cross-static-on-non-static-platform}
 
-Add `stdenv.cc.libc.static` (static output of glibc) to `buildInputs` conditionally on if `hostPlatform` uses `glibc`.
+Use `stdenvAdapters.makeStaticBinaries` to link a single executable statically with the host platform's libc.
+For example, override `stdenv` when building GNU Hello on Linux.
 
+```nix
+{
+  hello,
+  stdenv,
+  stdenvAdapters,
+}:
+hello.override {
+  stdenv = stdenvAdapters.makeStaticBinaries stdenv;
+}
+```
 
-e.g.
+The adapter passes `-static` to the linker and includes glibc's static output when the host platform uses glibc.
+Other libraries must already be available as static archives.
+Use [`pkgsStatic`](#cross-qa-static-executables) to build dependencies for static linking too.
+
+If you pass `-static` yourself and the linker reports `cannot find -lm` or `cannot find -lc`, add glibc's static output to `buildInputs`.
 
 ```nix
 {
@@ -243,17 +258,23 @@ e.g.
 }
 ```
 
-Examples of errors which this fixes.
+#### How do I cross-compile a statically linked executable for Linux? {#cross-qa-static-executables}
 
-`cannot find -lm: No such file or directory`
+Select the host platform with `pkgsCross` before applying `pkgsStatic`.
+Reversing the order can produce a dynamically linked executable.
 
-`cannot find -lc: No such file or directory`
+For example, build a static version of GNU Hello for AArch64 Linux.
+Use `file` to check that the executable is statically linked.
 
-::: {.note}
-At the time of writing, it is assumed the issue only happens on `glibc` because it splits the static libraries into a different output.
+```ShellSession
+$ nix-build '<nixpkgs>' -A pkgsCross.aarch64-multiplatform.pkgsStatic.hello
+$ file result/bin/hello
+result/bin/hello: ELF 64-bit LSB executable, ARM aarch64, version 1 (SYSV), statically linked, not stripped
+```
 
-::: {.note}
-You may want to look in to using `stdenvAdapters.makeStatic` or `pkgsStatic` or a `isStatic = true` platform.
+Here `pkgsStatic` switches the AArch64 host platform from glibc to musl and sets `isStatic = true`.
+The build platform stays the same.
+To run the executable on another architecture, see [Testing cross-compilation using emulation](#cross-qa-emulation).
 
 ## Cross-building packages {#sec-cross-usage}
 
