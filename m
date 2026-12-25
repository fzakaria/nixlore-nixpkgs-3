From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/54] mmg: use meta.cmakeConfigModules
Date: Fri, 25 Dec 2026 13:44:26 +0000
Message-ID: <607221.patch.62eb4ccbd06b@nixpkgs.nixlore.dev>
In-Reply-To: <607221@nixpkgs.nixlore.dev>
References: <607221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607221/commits/62eb4ccbd06b642acfdd4aae9b3f3cfa973971b8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225134426.cxUcBjyrS9ShZwbT174gmtJIrD9M6TCw7nsbhj9KwMM@z>

---
 pkgs/by-name/mm/mmg/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mm/mmg/package.nix b/pkgs/by-name/mm/mmg/package.nix
index 5ee5814cfd14..3d823b705f36 100644
--- a/pkgs/by-name/mm/mmg/package.nix
+++ b/pkgs/by-name/mm/mmg/package.nix
@@ -51,7 +51,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.tests = {
     cmake-config = testers.hasCmakeConfigModules {
-      moduleNames = [ "mmg" ];
       package = finalAttrs.finalPackage;
     };
   };
@@ -62,5 +61,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.unix;
     license = lib.licenses.lgpl3Plus;
     maintainers = with lib.maintainers; [ mkez ];
+    cmakeConfigModules = [ "mmg" ];
   };
 })
