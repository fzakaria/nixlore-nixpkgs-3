From: "Alexander Kjeldaas" <ak@formalprivacy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/40] Make __DATE__/__TIME__ deterministic when NIX_ENFORCE_PURITY=1
Date: Tue, 15 Apr 2014 14:02:18 +0000
Message-ID: <2281.patch.3dba999c6201@nixpkgs.nixlore.dev>
In-Reply-To: <2281@nixpkgs.nixlore.dev>
References: <2281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2281/commits/3dba999c62011e64222e593f835f63ebd3f0f47e
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/gcc-wrapper/gcc-wrapper.sh | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/build-support/gcc-wrapper/gcc-wrapper.sh b/pkgs/build-support/gcc-wrapper/gcc-wrapper.sh
index c53fd44207d0..3d7ae32a0668 100644
--- a/pkgs/build-support/gcc-wrapper/gcc-wrapper.sh
+++ b/pkgs/build-support/gcc-wrapper/gcc-wrapper.sh
@@ -85,6 +85,16 @@ fi
 extraAfter=($NIX_CFLAGS_COMPILE)
 extraBefore=()
 
+# When enforcing purity, pretend gcc can't find the current date and
+# time
+if test "$NIX_ENFORCE_PURITY" = "1"; then
+    extraAfter=(-D__DATE__=\"???-??-????\"
+	-D__TIME__=\"??:??:??\"
+        -Wno-builtin-macro-redefined
+	"${extraAfter[@]}")
+fi
+
+
 if test "$dontLink" != "1"; then
 
     # Add the flags that should only be passed to the compiler when
