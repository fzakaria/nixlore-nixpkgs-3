From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] electron: add gn flag node_path for electron 44+
Date: Tue, 22 Dec 2026 13:49:46 +0000
Message-ID: <605986.patch.8e7b1b976f4e@nixpkgs.nixlore.dev>
In-Reply-To: <605986@nixpkgs.nixlore.dev>
References: <605986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605986/commits/8e7b1b976f4e9285af5eb7071584f5f0748780cc
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 287998225e1c18a1f8bca47407ba667d9e472249)
---
 pkgs/development/tools/electron/common.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
index 74f0a3b24b01..2f830725d986 100644
--- a/pkgs/development/tools/electron/common.nix
+++ b/pkgs/development/tools/electron/common.nix
@@ -249,12 +249,13 @@ in
     v8_expose_public_symbols = true;
     enable_linux_installer = false;
     enable_pdf_save_to_drive = false;
+    generate_about_credits = false;
     node_openssl_path = "//third_party/boringssl";
     node_v8_path = "//v8";
     node_use_v8_platform = false;
   }
-  // lib.optionalAttrs (lib.versionOlder info.version "43") {
-    enterprise_cloud_content_analysis = false;
+  // lib.optionalAttrs (lib.versionAtLeast info.version "44") {
+    node_path = "//third_party/electron_node";
   }
   // {
 
