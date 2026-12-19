From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] electron: add gn flag node_path for electron 44+
Date: Sat, 19 Dec 2026 17:27:02 +0000
Message-ID: <604736.patch.185851939221@nixpkgs.nixlore.dev>
In-Reply-To: <604736@nixpkgs.nixlore.dev>
References: <604736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604736/commits/18585193922154d7dd45dc60d8a0e4e75a78597e
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219172702.0DQwi9LFzJERcSvFQmgWHx3pn0BUPybT8AmA0zVHoG8@z>

---
 pkgs/development/tools/electron/common.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
index 515b32d68d6d..e9bb95f8b19d 100644
--- a/pkgs/development/tools/electron/common.nix
+++ b/pkgs/development/tools/electron/common.nix
@@ -238,12 +238,14 @@ in
     v8_expose_public_symbols = true;
     enable_linux_installer = false;
     enable_pdf_save_to_drive = false;
+    generate_about_credits = false;
     node_openssl_path = "//third_party/boringssl";
     node_v8_path = "//v8";
     node_use_v8_platform = false;
   }
   // lib.optionalAttrs (lib.versionOlder info.version "43") {
     enterprise_cloud_content_analysis = false;
+    node_path = "//third_party/electron_node";
   }
   // {
 
