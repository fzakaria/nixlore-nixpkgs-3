From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] electron: add gn flag node_path for electron 44+
Date: Sat, 19 Dec 2026 17:27:02 +0000
Message-ID: <604736.patch.287998225e1c@nixpkgs.nixlore.dev>
In-Reply-To: <604736@nixpkgs.nixlore.dev>
References: <604736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604736/commits/287998225e1c18a1f8bca47407ba667d9e472249
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/electron/common.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
index 515b32d68d6d..b9a1f5239ae8 100644
--- a/pkgs/development/tools/electron/common.nix
+++ b/pkgs/development/tools/electron/common.nix
@@ -238,12 +238,13 @@ in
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
 
