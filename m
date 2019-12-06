From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] ghostscript: add patches for CVE-2019-3838
Date: Fri, 06 Dec 2019 22:11:54 +0000
Message-ID: <75121.patch.39d05b1e11ba@nixpkgs.nixlore.dev>
In-Reply-To: <75121@nixpkgs.nixlore.dev>
References: <75121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75121/commits/39d05b1e11baecbf4fc40c76f7c45bfdb1592acd
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

again, context-adjusted patches cribbed from debian's 9.26a~dfsg-0+deb9u6

(cherry picked from commit 4e2898948456e7ddcbcfa62517618418a4149846)
---
 .../9.26-CVE-2019-3838-part-1.patch           | 27 ++++++++++++++++++
 .../9.26-CVE-2019-3838-part-2.patch           | 28 +++++++++++++++++++
 pkgs/misc/ghostscript/default.nix             |  2 ++
 3 files changed, 57 insertions(+)
 create mode 100644 pkgs/misc/ghostscript/9.26-CVE-2019-3838-part-1.patch
 create mode 100644 pkgs/misc/ghostscript/9.26-CVE-2019-3838-part-2.patch

diff --git a/pkgs/misc/ghostscript/9.26-CVE-2019-3838-part-1.patch b/pkgs/misc/ghostscript/9.26-CVE-2019-3838-part-1.patch
new file mode 100644
index 000000000000..c66c6835f535
--- /dev/null
+++ b/pkgs/misc/ghostscript/9.26-CVE-2019-3838-part-1.patch
@@ -0,0 +1,27 @@
+From: Chris Liddell <chris.liddell@artifex.com>
+Date: Wed, 20 Feb 2019 09:54:28 +0000
+Subject: Bug 700576: Make a transient proc executeonly (in DefineResource).
+Origin: https://git.ghostscript.com/?p=ghostpdl.git;a=commitdiff;h=ed9fcd95bb01f0768bf273b2526732e381202319
+Bug-Debian-Security: https://security-tracker.debian.org/tracker/CVE-2019-3838
+Bug-Debian: https://bugs.debian.org/925257
+Bug: https://bugs.ghostscript.com/show_bug.cgi?id=700576
+
+This prevents access to .forceput
+
+Solution originally suggested by cbuissar@redhat.com.
+[Salvatore Bonaccorso: Backport for context in 9.26a]
+---
+ Resource/Init/gs_res.ps | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+--- a/Resource/Init/gs_res.ps
++++ b/Resource/Init/gs_res.ps
+@@ -425,7 +425,7 @@ status {
+                         % so we have to use .forcedef here.
+                   /.Instances 1 index .forcedef	% Category dict is read-only
+                 } executeonly if
+-              }
++              } executeonly
+               { .LocalInstances dup //.emptydict eq
+                  { pop 3 dict localinstancedict Category 2 index put
+                  }
diff --git a/pkgs/misc/ghostscript/9.26-CVE-2019-3838-part-2.patch b/pkgs/misc/ghostscript/9.26-CVE-2019-3838-part-2.patch
new file mode 100644
index 000000000000..5ed8e0b79d31
--- /dev/null
+++ b/pkgs/misc/ghostscript/9.26-CVE-2019-3838-part-2.patch
@@ -0,0 +1,28 @@
+From: Chris Liddell <chris.liddell@artifex.com>
+Date: Fri, 22 Feb 2019 12:28:23 +0000
+Subject: Bug 700576(redux): an extra transient proc needs executeonly'ed.
+Origin: https://git.ghostscript.com/?p=ghostpdl.git;a=commitdiff;h=a82601e8f95a2f2147f3b3b9e44ec2b8f3a6be8b
+Bug-Debian-Security: https://security-tracker.debian.org/tracker/CVE-2019-3838
+Bug-Debian: https://bugs.debian.org/925257
+Bug: https://bugs.ghostscript.com/show_bug.cgi?id=700576
+
+---
+ Resource/Init/gs_res.ps | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/Resource/Init/gs_res.ps b/Resource/Init/gs_res.ps
+index 82a1fdf3d5ee..1e28e25b1788 100644
+--- a/Resource/Init/gs_res.ps
++++ b/Resource/Init/gs_res.ps
+@@ -438,7 +438,7 @@ status {
+                         % Now make the resource value read-only.
+              0 2 copy get { readonly } .internalstopped pop
+              dup 4 1 roll put exch pop exch pop
+-           }
++           } executeonly
+            { /defineresource cvx /typecheck signaloperror
+            }
+         ifelse
+-- 
+2.11.0
+
diff --git a/pkgs/misc/ghostscript/default.nix b/pkgs/misc/ghostscript/default.nix
index ff4b2679cb23..c8bd4fe8dd5c 100644
--- a/pkgs/misc/ghostscript/default.nix
+++ b/pkgs/misc/ghostscript/default.nix
@@ -55,6 +55,8 @@ stdenv.mkDerivation rec {
     ./9.26-CVE-2019-3835-part-2.patch
     ./9.26-CVE-2019-3835-part-3.patch
     ./9.26-CVE-2019-3835-part-4.patch
+    ./9.26-CVE-2019-3838-part-1.patch
+    ./9.26-CVE-2019-3838-part-2.patch
     (fetchpatch {
       name = "CVE-2019-3839-part-1";
       url = "http://git.ghostscript.com/?p=ghostpdl.git;a=patch;h=4ec9ca74bed49f2a82acb4bf430eae0d8b3b75c9";
