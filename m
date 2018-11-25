From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] sage: 8.5.beta3 -> 8.5.beta4
Date: Sun, 25 Nov 2018 18:37:57 +0000
Message-ID: <51039.patch.90cebaf8280d@nixpkgs.nixlore.dev>
In-Reply-To: <51039@nixpkgs.nixlore.dev>
References: <51039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51039/commits/90cebaf8280d819289438429a53214d1656d942d
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sage/patches/no-invalid-gap-test.patch    | 19 +++++++++++++++++++
 .../science/math/sage/sage-src.nix            |  6 ++++--
 2 files changed, 23 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/applications/science/math/sage/patches/no-invalid-gap-test.patch

diff --git a/pkgs/applications/science/math/sage/patches/no-invalid-gap-test.patch b/pkgs/applications/science/math/sage/patches/no-invalid-gap-test.patch
new file mode 100644
index 000000000000..546a78764897
--- /dev/null
+++ b/pkgs/applications/science/math/sage/patches/no-invalid-gap-test.patch
@@ -0,0 +1,19 @@
+diff --git a/src/sage/libs/gap/util.pyx b/src/sage/libs/gap/util.pyx
+index bdde6aa60f..50459534f8 100644
+--- a/src/sage/libs/gap/util.pyx
++++ b/src/sage/libs/gap/util.pyx
+@@ -165,14 +165,6 @@ def gap_root():
+         sage: from sage.libs.gap.util import gap_root
+         sage: gap_root()   # random output
+         '/home/vbraun/opt/sage-5.3.rc0/local/gap/latest'
+-
+-    If GAP_ROOT_DIR is undefined or pointing to the wrong location,
+-    fall back code should be used to determine gapdir::
+-
+-        sage: import os
+-        sage: os.system("GAP_ROOT_DIR=/not_a_path sage -c \"sage.libs.gap.util.gap_root()\"")
+-        The gap-4.5.5.spkg (or later) seems to be not installed!
+-        ...
+     """
+     import os.path
+     if os.path.exists(GAP_ROOT_DIR):
diff --git a/pkgs/applications/science/math/sage/sage-src.nix b/pkgs/applications/science/math/sage/sage-src.nix
index a0c828289830..dd96121925fe 100644
--- a/pkgs/applications/science/math/sage/sage-src.nix
+++ b/pkgs/applications/science/math/sage/sage-src.nix
@@ -9,14 +9,14 @@
 # all get the same sources with the same patches applied.
 
 stdenv.mkDerivation rec {
-  version = "8.5.beta3";
+  version = "8.5.beta4";
   name = "sage-src-${version}";
 
   src = fetchFromGitHub {
     owner = "sagemath";
     repo = "sage";
     rev = version;
-    sha256 = "1nhhx576188q87ma7yygp1mgqs2mcjk89cy4dqibzbv0vmhasz3c";
+    sha256 = "0x8zi5c1glw5h7231yxdyklmf1vgrvf0zvzwa4qwnm7x2nky62zf";
   };
 
   # Patches needed because of particularities of nix or the way this is packaged.
@@ -46,6 +46,8 @@ stdenv.mkDerivation rec {
     # tests) are also run. That is necessary to test dochtml individually. See
     # https://trac.sagemath.org/ticket/26110 for an upstream discussion.
     ./patches/Only-test-py2-py3-optional-tests-when-all-of-sage-is.patch
+
+    ./patches/no-invalid-gap-test.patch
   ];
 
   # Patches needed because of package updates. We could just pin the versions of
