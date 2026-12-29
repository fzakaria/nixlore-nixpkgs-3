From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib1305: add fulltest in passthru
Date: Tue, 29 Dec 2026 11:38:46 +0000
Message-ID: <608891.patch.9ab4a62ca1ef@nixpkgs.nixlore.dev>
In-Reply-To: <608891@nixpkgs.nixlore.dev>
References: <608891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608891/commits/9ab4a62ca1ef101b7e0b8226af55eb7ad226e0a9
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 4 Hydrogen high)
Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../li/lib1305/fulltest-main-guard.patch      | 26 +++++++++++++++++++
 pkgs/by-name/li/lib1305/package.nix           | 25 ++++++++++++++++--
 2 files changed, 49 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/li/lib1305/fulltest-main-guard.patch

diff --git a/pkgs/by-name/li/lib1305/fulltest-main-guard.patch b/pkgs/by-name/li/lib1305/fulltest-main-guard.patch
new file mode 100644
index 000000000000..1861f3714d16
--- /dev/null
+++ b/pkgs/by-name/li/lib1305/fulltest-main-guard.patch
@@ -0,0 +1,26 @@
+Guard the generated `lib1305-fulltest` entrypoint with `if __name__ == '__main__':`.
+
+In Python 3.14 on Linux, `multiprocessing` defaults to the `forkserver` start
+method instead of `fork`. Without this guard, worker processes spawned by
+`multiprocessing.Pool` re-import `lib1305-fulltest` and re-enter `doit(todo)`,
+failing with a bootstrapping `RuntimeError`.
+
+diff --git a/scripts-build/fulltest-convert b/scripts-build/fulltest-convert
+--- a/scripts-build/fulltest-convert
++++ b/scripts-build/fulltest-convert
+@@ -31,10 +31,11 @@ print(']')
+ print('todo = [task+(offset,) for task in todo for offset in range(1 if task[0] in ("encode","decode","sort") else 2)]')
+ print('todo = [(False,)+task for task in todo]+[(True,)+task for task in todo if task[-1] == 0]')
+ print('')
+-print('if not doit(todo):')
+-print("  print('some tests failed')")
+-print('  sys.exit(111)')
+-print("print('full tests succeeded')")
++print("if __name__ == '__main__':")
++print('  if not doit(todo):')
++print("    print('some tests failed')")
++print('    sys.exit(111)')
++print("  print('full tests succeeded')")
+ 
+ sys.stdout.flush()
+ os.fchmod(sys.stdout.fileno(),0o755)
diff --git a/pkgs/by-name/li/lib1305/package.nix b/pkgs/by-name/li/lib1305/package.nix
index 2811e9d7f0f3..f63e4710235a 100644
--- a/pkgs/by-name/li/lib1305/package.nix
+++ b/pkgs/by-name/li/lib1305/package.nix
@@ -3,6 +3,7 @@
   lib,
   python3,
   fetchzip,
+  testers,
   versionCheckHook,
   valgrind,
   valgrindSupport ?
@@ -22,7 +23,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-QB8yd+Ul20HhUjGG/ou4lX67wUajjxqIZBbBKMTWMTU=";
   };
 
-  patches = [ ./environment-variable-tools.patch ];
+  patches = [
+    ./environment-variable-tools.patch
+    ./fulltest-main-guard.patch
+  ];
 
   postPatch = ''
     patchShebangs configure
@@ -84,7 +88,24 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstallCheck
   '';
 
-  passthru.updateScript = ./update.sh;
+  passthru = {
+    updateScript = ./update.sh;
+    tests = lib.optionalAttrs valgrindSupport {
+      # Requires BMI2 on x86_64 hosts (upstream fails with "CPU does not support implementation" otherwise).
+      fulltest = testers.runCommand {
+        name = "lib1305-fulltest";
+        nativeBuildInputs = [
+          finalAttrs.finalPackage
+          python3
+          valgrind
+        ];
+        script = ''
+          THREADS=$NIX_BUILD_CORES python3 ${lib.getExe' finalAttrs.finalPackage "lib1305-fulltest"}
+          touch "$out"
+        '';
+      };
+    };
+  };
 
   meta = {
     homepage = "https://lib1305.cr.yp.to";
