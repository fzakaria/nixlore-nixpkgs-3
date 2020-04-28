From: "Keshav Kini" <keshav.kini@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] acl2: fix AArch64 Linux build
Date: Tue, 28 Apr 2020 00:27:06 +0000
Message-ID: <86158.patch.b1ee579aa75d@nixpkgs.nixlore.dev>
In-Reply-To: <86158@nixpkgs.nixlore.dev>
References: <86158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86158/commits/b1ee579aa75d9e46c2c073f80f3554ca5af5364b
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-Fix-detection-of-RDTSC-on-SBCL.patch | 26 +++++++++++++++++++
 .../development/interpreters/acl2/default.nix |  6 +++--
 2 files changed, 30 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/interpreters/acl2/0001-Fix-detection-of-RDTSC-on-SBCL.patch

diff --git a/pkgs/development/interpreters/acl2/0001-Fix-detection-of-RDTSC-on-SBCL.patch b/pkgs/development/interpreters/acl2/0001-Fix-detection-of-RDTSC-on-SBCL.patch
new file mode 100644
index 000000000000..6ab04ee217dd
--- /dev/null
+++ b/pkgs/development/interpreters/acl2/0001-Fix-detection-of-RDTSC-on-SBCL.patch
@@ -0,0 +1,26 @@
+From c53de3a5437751371112422ad95ed2ac2f9505a9 Mon Sep 17 00:00:00 2001
+From: Keshav Kini <keshav.kini@gmail.com>
+Date: Mon, 27 Apr 2020 17:21:25 -0700
+Subject: [PATCH] Fix detection of RDTSC on SBCL
+
+Backported from a subset of https://github.com/acl2/acl2/commit/c3803f5046db4e847f9134a9d9ccec8f499acab8
+---
+ memoize-raw.lisp | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/memoize-raw.lisp b/memoize-raw.lisp
+index 205e78653..6d1f8153b 100644
+--- a/memoize-raw.lisp
++++ b/memoize-raw.lisp
+@@ -205,7 +205,7 @@
+ ; a successful build and used it for (profile 'rewrite) followed by
+ ; :mini-proveall and then (memsum), on top of both SBCL 1.1.11 and SBCL 1.4.7.
+ 
+-       (not (ignore-errors (sb-vm::%read-cycle-counter)))
++       (ignore-errors (sb-vm::%read-cycle-counter))
+    (pushnew :RDTSC *features*)))
+ 
+ #+rdtsc
+-- 
+2.25.3
+
diff --git a/pkgs/development/interpreters/acl2/default.nix b/pkgs/development/interpreters/acl2/default.nix
index 39b243a0ce6a..a80c91b73964 100644
--- a/pkgs/development/interpreters/acl2/default.nix
+++ b/pkgs/development/interpreters/acl2/default.nix
@@ -27,7 +27,10 @@ in stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  phases = "unpackPhase installPhase";
+  phases = "unpackPhase patchPhase installPhase";
+
+  # Needed for AArch64 build
+  patches = [ ./0001-Fix-detection-of-RDTSC-on-SBCL.patch ];
 
   installSuffix = "acl2";
 
@@ -73,6 +76,5 @@ in stdenv.mkDerivation rec {
     license = stdenv.lib.licenses.bsd3;
     maintainers = with stdenv.lib.maintainers; [ kini raskin ];
     platforms = stdenv.lib.platforms.all;
-    broken = stdenv.isAarch64 && stdenv.isLinux;
   };
 }
