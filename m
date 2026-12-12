From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] paperless-ngx.frontend: fix meta.pos
Date: Sat, 12 Dec 2026 17:54:19 +0000
Message-ID: <601443.patch.8985c2e0d121@nixpkgs.nixlore.dev>
In-Reply-To: <601443@nixpkgs.nixlore.dev>
References: <601443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601443/commits/8985c2e0d1216c4c3147c40f0f50cb449f74e66d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paperless-ngx/frontend.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/paperless-ngx/frontend.nix b/pkgs/by-name/pa/paperless-ngx/frontend.nix
index 24855cff99a4..34397d7c1e52 100644
--- a/pkgs/by-name/pa/paperless-ngx/frontend.nix
+++ b/pkgs/by-name/pa/paperless-ngx/frontend.nix
@@ -82,5 +82,14 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  inherit meta;
+  meta = {
+    inherit (meta)
+      description
+      homepage
+      changelog
+      license
+      platforms
+      maintainers
+      ;
+  };
 })
