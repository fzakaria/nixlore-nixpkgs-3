From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] paperless-ngx.frontend: fix meta.pos
Date: Sat, 12 Dec 2026 17:54:19 +0000
Message-ID: <601443.patch.7e4ec60954ee@nixpkgs.nixlore.dev>
In-Reply-To: <601443@nixpkgs.nixlore.dev>
References: <601443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601443/commits/7e4ec60954ee3e47b523fb1844816d4a136ba0bb
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paperless-ngx/frontend.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/paperless-ngx/frontend.nix b/pkgs/by-name/pa/paperless-ngx/frontend.nix
index 24855cff99a4..2a48a41767fe 100644
--- a/pkgs/by-name/pa/paperless-ngx/frontend.nix
+++ b/pkgs/by-name/pa/paperless-ngx/frontend.nix
@@ -82,5 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  inherit meta;
+  meta = {
+    inherit (meta) description homepage changelog license platforms maintainers;
+  };
 })
