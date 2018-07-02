From: "Symphorien Gibol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nghttp2: backport fix for CVE-2018-1000168
Date: Mon, 02 Jul 2018 22:05:15 +0000
Message-ID: <42888.patch.c8d83a16c1da@nixpkgs.nixlore.dev>
In-Reply-To: <42888@nixpkgs.nixlore.dev>
References: <42888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42888/commits/c8d83a16c1da1732c875c95a033e6ef9b6f2327a
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

backports commit https://github.com/nghttp2/nghttp2/commit/b1bd6035e884b3d83748914a3b5f2a8e52a78a2f
---
 .../libraries/nghttp2/CVE-2018-1000168.patch  | 22 +++++++++++++++++++
 .../development/libraries/nghttp2/default.nix |  4 ++++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/libraries/nghttp2/CVE-2018-1000168.patch

diff --git a/pkgs/development/libraries/nghttp2/CVE-2018-1000168.patch b/pkgs/development/libraries/nghttp2/CVE-2018-1000168.patch
new file mode 100644
index 000000000000..5c77c180b4aa
--- /dev/null
+++ b/pkgs/development/libraries/nghttp2/CVE-2018-1000168.patch
@@ -0,0 +1,22 @@
+From b1bd6035e884b3d83748914a3b5f2a8e52a78a2f Mon Sep 17 00:00:00 2001
+From: Tatsuhiro Tsujikawa <tatsuhiro.t@gmail.com>
+Date: Sat, 7 Apr 2018 00:27:55 +0900
+Subject: [PATCH] Fix frame handling
+
+---
+source: https://github.com/nghttp2/nghttp2/commit/b1bd6035e884b3d83748914a3b5f2a8e52a78a2f
+
+diff --git a/lib/nghttp2_frame.c b/lib/nghttp2_frame.c
+index 210df0584..fa7cb6953 100644
+--- a/lib/nghttp2_frame.c
++++ b/lib/nghttp2_frame.c
+@@ -215,6 +215,9 @@ void nghttp2_frame_altsvc_free(nghttp2_extension *frame, nghttp2_mem *mem) {
+   nghttp2_ext_altsvc *altsvc;
+ 
+   altsvc = frame->payload;
++  if (altsvc == NULL) {
++    return;
++  }
+   /* We use the same buffer for altsvc->origin and
+      altsvc->field_value. */
+   nghttp2_mem_free(mem, altsvc->origin);
diff --git a/pkgs/development/libraries/nghttp2/default.nix b/pkgs/development/libraries/nghttp2/default.nix
index d534cd59bd83..157acb22be75 100644
--- a/pkgs/development/libraries/nghttp2/default.nix
+++ b/pkgs/development/libraries/nghttp2/default.nix
@@ -24,6 +24,10 @@ stdenv.mkDerivation rec {
     sha256 = "18ys6p39yvm9wjjzhhlw35c9m8f5gf4dk9jbshibj19q4js1pnv9";
   };
 
+  patches = [
+    ./CVE-2018-1000168.patch
+  ];
+
   outputs = [ "bin" "out" "dev" "lib" ];
 
   nativeBuildInputs = [ pkgconfig ];
