From: "Badi' Abdul-Wahid" <io@badi.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] visidata: add darwin to supported platforms
Date: Tue, 12 May 2020 19:03:37 +0000
Message-ID: <87692.patch.b3329478be02@nixpkgs.nixlore.dev>
In-Reply-To: <87692@nixpkgs.nixlore.dev>
References: <87692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87692/commits/b3329478be02f807fd3d6fdf137a407a9cecc2e6
X-GitHub-Login: badmutex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/visidata/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/visidata/default.nix b/pkgs/applications/misc/visidata/default.nix
index cc88cb1751ef..4cecf07f0fa3 100644
--- a/pkgs/applications/misc/visidata/default.nix
+++ b/pkgs/applications/misc/visidata/default.nix
@@ -43,7 +43,7 @@ buildPythonApplication rec {
     description = "Interactive terminal multitool for tabular data";
     license = lib.licenses.gpl3;
     maintainers = [ lib.maintainers.raskin ];
-    platforms = lib.platforms.linux;
+    platforms = with lib.platforms; linux ++ darwin;
     homepage = "http://visidata.org/";
   };
 }
