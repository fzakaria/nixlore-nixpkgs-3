From: "Spencer Whitt" <sw@swhitt.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] sl: build on Darwin
Date: Sat, 04 Apr 2015 06:09:48 +0000
Message-ID: <7162.patch.d5225d54adbc@nixpkgs.nixlore.dev>
In-Reply-To: <7162@nixpkgs.nixlore.dev>
References: <7162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7162/commits/d5225d54adbce0104c355bd420d804dfe695e163
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/sl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/sl/default.nix b/pkgs/tools/misc/sl/default.nix
index aa35461a7a9e..f5bc2edf3caa 100644
--- a/pkgs/tools/misc/sl/default.nix
+++ b/pkgs/tools/misc/sl/default.nix
@@ -27,6 +27,6 @@ stdenv.mkDerivation {
       url = https://github.com/mtoyoda/sl/blob/master/LICENSE;
     };
     description = "Steam Locomotive runs across your terminal when you type 'sl'";
-    platforms = with stdenv.lib.platforms; linux;
+    platforms = with stdenv.lib.platforms; unix;
   };
 }
