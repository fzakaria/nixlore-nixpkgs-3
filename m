From: "tioan" <mail@tioan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] c-blosc2: fix heap buffer overflow in zfp compressors
Date: Sun, 22 Nov 2026 13:13:23 +0000
Message-ID: <591727.patch.edd367cee5bf@nixpkgs.nixlore.dev>
In-Reply-To: <591727@nixpkgs.nixlore.dev>
References: <591727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591727/commits/edd367cee5bf2e8809e1165dd69767cd6629d877
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261122131323.5fief3kwzi5yt7PN7m9mvWQnJ-0EmGLG_ijaAOhzOzE@z>

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/c-/c-blosc2/package.nix          |  6 ++++
 .../c-/c-blosc2/zfp-check-output-size.patch   | 34 +++++++++++++++++++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/c-/c-blosc2/zfp-check-output-size.patch

diff --git a/pkgs/by-name/c-/c-blosc2/package.nix b/pkgs/by-name/c-/c-blosc2/package.nix
index e74a474ec529..f304141b319d 100644
--- a/pkgs/by-name/c-/c-blosc2/package.nix
+++ b/pkgs/by-name/c-/c-blosc2/package.nix
@@ -25,6 +25,12 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-nNwCWOgE+W/RQ+ms/Ov6EQp7DnZXlnYOHJZZWizzWew=";
   };
 
+  patches = [
+    # Fix heap buffer overflow in the ZFP compressors when the compressed
+    # stream is smaller than the input but larger than the output buffer
+    ./zfp-check-output-size.patch
+  ];
+
   # https://github.com/NixOS/nixpkgs/issues/144170
   postPatch = ''
     sed -i -E \
diff --git a/pkgs/by-name/c-/c-blosc2/zfp-check-output-size.patch b/pkgs/by-name/c-/c-blosc2/zfp-check-output-size.patch
new file mode 100644
index 000000000000..f48aa77297ef
--- /dev/null
+++ b/pkgs/by-name/c-/c-blosc2/zfp-check-output-size.patch
@@ -0,0 +1,34 @@
+Check the compressed size against output_len before copying the ZFP
+stream into the output buffer. Only input_len was checked, so a
+stream smaller than the input but larger than the output buffer
+overflowed it.
+
+--- a/plugins/codecs/zfp/blosc2-zfp.c
++++ b/plugins/codecs/zfp/blosc2-zfp.c
+@@ -278,7 +278,7 @@
+     free(aux_out);
+     return (int) zfpsize;
+   }
+-  if ((int32_t) zfpsize >= input_len) {
++  if ((int32_t) zfpsize >= input_len || (int32_t) zfpsize > output_len) {
+     BLOSC_TRACE_ERROR("\n ZFP: Compressed data is bigger than input! \n");
+     free(aux_out);
+     return 0;
+@@ -577,7 +577,7 @@
+     free(aux_out);
+     return (int) zfpsize;
+   }
+-  if ((int32_t) zfpsize >= input_len) {
++  if ((int32_t) zfpsize >= input_len || (int32_t) zfpsize > output_len) {
+     BLOSC_TRACE_ERROR("\n ZFP: Compressed data is bigger than input! \n");
+     free(aux_out);
+     return 0;
+@@ -887,7 +887,7 @@
+     free(aux_out);
+     return (int) zfpsize;
+   }
+-  if ((int32_t) zfpsize >= input_len) {
++  if ((int32_t) zfpsize >= input_len || (int32_t) zfpsize > output_len) {
+     BLOSC_TRACE_ERROR("\n ZFP: Compressed data is bigger than input! \n");
+     free(aux_out);
+     return 0;
