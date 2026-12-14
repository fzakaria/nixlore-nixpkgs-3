From: "myul" <hdx0729@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fcitx5-vinput: 2.5.0 -> 3.0.1
Date: Mon, 14 Dec 2026 03:11:03 +0000
Message-ID: <602165.patch.66b4dab01adb@nixpkgs.nixlore.dev>
In-Reply-To: <602165@nixpkgs.nixlore.dev>
References: <602165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602165/commits/66b4dab01adb9d2092f08fbb53e6ce9f08acafe8
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214031103.W4GzJwLyjMFT5n0XSrGzH-kz3zXslwotl9LcUydcHt4@z>

https://github.com/vinput-universe/vinput/releases/tag/v3.0.0
https://github.com/vinput-universe/vinput/releases/tag/v3.0.1

Upstream 3.0 split the project into self-contained Fcitx5, Fcitx4 and IBus
frontends and moved the repository to vinput-universe/vinput. Keep this
attribute on the Fcitx5 frontend and select it explicitly in the CMake flags.

Assisted-by: Codex CLI 0.174.0 (model DeepSeek-V4.1-Flash)
---
 pkgs/by-name/fc/fcitx5-vinput/package.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fc/fcitx5-vinput/package.nix b/pkgs/by-name/fc/fcitx5-vinput/package.nix
index 6edd2b2328ed..482c39470640 100644
--- a/pkgs/by-name/fc/fcitx5-vinput/package.nix
+++ b/pkgs/by-name/fc/fcitx5-vinput/package.nix
@@ -25,16 +25,16 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fcitx5-vinput" + lib.optionalString (!enableLocalAsr) "-lite";
-  version = "2.5.0";
+  version = "3.0.1";
 
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchFromGitHub {
-    owner = "fcitx5-vinput";
-    repo = "fcitx5-vinput";
+    owner = "vinput-universe";
+    repo = "vinput";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-T1DI9WXTWJ8pNbCa1JHbLyvbpt4oqaGtDb48cBsq89U=";
+    hash = "sha256-GJ9M7hVcvXII43OcElI8O/XlCSXWCJSHR8qCb573EOI=";
   };
 
   nativeBuildInputs = [
@@ -63,6 +63,12 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
+    # v3.0 split the frontends into self-contained packages; this attribute is
+    # the Fcitx5 one, so never build the Fcitx4 or IBus frontends here.
+    (lib.cmakeBool "VINPUT_BUILD_CORE" true)
+    (lib.cmakeBool "VINPUT_BUILD_FCITX5_ADDON" true)
+    (lib.cmakeBool "VINPUT_BUILD_FCITX4_ADDON" false)
+    (lib.cmakeBool "VINPUT_BUILD_IBUS_FRONTEND" false)
     # "bundled" copies the sherpa-onnx and onnxruntime libraries that find_library() located
     # out of the store into $out/lib/fcitx5-vinput, and points the daemon's INSTALL_RPATH at
     # that directory. "system" links against the store copies instead and installs nothing.
@@ -98,7 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
         "Voice input addon for Fcitx5 with local and cloud ASR"
       else
         "Voice input addon for Fcitx5 with only cloud ASR";
-    homepage = "https://github.com/fcitx5-vinput/fcitx5-vinput";
+    homepage = "https://github.com/vinput-universe/vinput";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ myul ];
     platforms = lib.platforms.linux;
