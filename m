From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pocketsphinx: fix on darwin
Date: Fri, 01 Jan 2027 21:36:33 +0000
Message-ID: <610302.patch.14cc774c274c@nixpkgs.nixlore.dev>
In-Reply-To: <610302@nixpkgs.nixlore.dev>
References: <610302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610302/commits/14cc774c274cea4d987ba057c17d1ed72fe09c0c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (mistral-5-flash)
---
 pkgs/by-name/po/pocketsphinx/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/pocketsphinx/package.nix b/pkgs/by-name/po/pocketsphinx/package.nix
index 9f8bebdcd094..546c3f67d993 100644
--- a/pkgs/by-name/po/pocketsphinx/package.nix
+++ b/pkgs/by-name/po/pocketsphinx/package.nix
@@ -24,6 +24,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-bB/k1KRrdP52MN5iZr2Q2MGWh0JOCsqJxccUyVu2Va0=";
   };
 
+  postPatch =
+    # Initialize counts before validating malformed models with no n-gram declarations.
+    ''
+      substituteInPlace src/lm/ngram_model_trie.c \
+        --replace-fail \
+          "uint32 counts[NGRAM_MAX_ORDER];" \
+          "uint32 counts[NGRAM_MAX_ORDER] = { 0 };"
+    '';
+
   nativeBuildInputs = [
     cmake
     doxygen
@@ -65,7 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Small speech recognizer";
     homepage = "https://github.com/cmusphinx/pocketsphinx";
-    changelog = "https://github.com/cmusphinx/pocketsphinx/blob/v${finalAttrs.version}/NEWS";
+    changelog = "https://github.com/cmusphinx/pocketsphinx/blob/${finalAttrs.src.rev}/NEWS";
     license =
       with lib.licenses;
       AND [
